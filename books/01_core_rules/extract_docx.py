import os
import zipfile
import xml.etree.ElementTree as ET

DOCX_PATH = r"C:\Users\Alexey\Downloads\Gang Showdown - Основные правила 1.4.docx"
TARGET_DIR = r"C:\Users\Alexey\Typst\SkirmishRulesDevelopment\books\01_core_rules"
IMG_DIR = os.path.join(TARGET_DIR, "assets", "images")
RAW_DIR = os.path.join(TARGET_DIR, "extracted_raw")

os.makedirs(IMG_DIR, exist_ok=True)
os.makedirs(RAW_DIR, exist_ok=True)

print(f"Opening {DOCX_PATH}...")
with zipfile.ZipFile(DOCX_PATH, 'r') as z:
    # 1. Extract all media files
    media_files = [f for f in z.namelist() if f.startswith("word/media/")]
    print(f"Found {len(media_files)} media files.")
    for mf in media_files:
        filename = os.path.basename(mf)
        out_path = os.path.join(IMG_DIR, filename)
        with open(out_path, 'wb') as out_f:
            out_f.write(z.read(mf))
    print(f"Extracted all images to {IMG_DIR}")

    # 2. Extract and parse document.xml
    xml_content = z.read("word/document.xml")
    with open(os.path.join(RAW_DIR, "document.xml"), 'wb') as f:
        f.write(xml_content)

    # Simple text and table parser
    tree = ET.fromstring(xml_content)
    namespaces = {
        'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
        'r': 'http://schemas.openxmlformats.org/officeDocument/2006/relationships',
        'a': 'http://schemas.openxmlformats.org/drawingml/2006/main'
    }

    paragraphs = []
    # Find all paragraphs and tables
    body = tree.find('w:body', namespaces)
    if body is not None:
        for child in body:
            tag = child.tag.split('}')[-1]
            if tag == 'p': # paragraph
                text_runs = []
                is_bold = False
                p_style = None
                pPr = child.find('w:pPr', namespaces)
                if pPr is not None:
                    pStyle = pPr.find('w:pStyle', namespaces)
                    if pStyle is not None:
                        p_style = pStyle.get(f"{{{namespaces['w']}}}val")

                # Check for images inside drawing
                drawings = child.findall('.//w:drawing', namespaces)
                has_image = len(drawings) > 0

                for r in child.findall('.//w:r', namespaces):
                    r_text = "".join([t.text for t in r.findall('.//w:t', namespaces) if t.text])
                    r_bold = r.find('.//w:b', namespaces) is not None
                    if r_bold and r_text:
                        text_runs.append(f"**{r_text}**")
                    elif r_text:
                        text_runs.append(r_text)
                
                full_text = "".join(text_runs).strip()
                if full_text or has_image:
                    paragraphs.append({
                        "type": "p",
                        "style": p_style,
                        "text": full_text,
                        "has_image": has_image
                    })
            elif tag == 'tbl': # table
                table_rows = []
                for tr in child.findall('.//w:tr', namespaces):
                    row_cells = []
                    for tc in tr.findall('.//w:tc', namespaces):
                        cell_texts = []
                        for t in tc.findall('.//w:t', namespaces):
                            if t.text:
                                cell_texts.append(t.text)
                        row_cells.append(" ".join(cell_texts).strip())
                    table_rows.append(row_cells)
                paragraphs.append({
                    "type": "table",
                    "rows": table_rows
                })

    out_txt_path = os.path.join(RAW_DIR, "extracted_text.txt")
    with open(out_txt_path, 'w', encoding='utf-8') as out_f:
        for item in paragraphs:
            if item["type"] == "p":
                prefix = f"[{item['style']}] " if item['style'] else ""
                img_tag = " <HAS_IMAGE>" if item['has_image'] else ""
                out_f.write(f"{prefix}{item['text']}{img_tag}\n")
            elif item["type"] == "table":
                out_f.write("\n--- TABLE ---\n")
                for row in item["rows"]:
                    out_f.write(" | ".join(row) + "\n")
                out_f.write("--- END TABLE ---\n\n")

    print(f"Extracted {len(paragraphs)} elements to {out_txt_path}")
