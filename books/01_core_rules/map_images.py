import os
import zipfile
import xml.etree.ElementTree as ET

DOCX_PATH = r"C:\Users\Alexey\Downloads\Gang Showdown - Основные правила 1.4.docx"

with zipfile.ZipFile(DOCX_PATH, 'r') as z:
    # 1. Parse document.xml.rels
    rels_xml = z.read("word/_rels/document.xml.rels")
    rels_tree = ET.fromstring(rels_xml)
    rel_map = {}
    for rel in rels_tree:
        rId = rel.get("Id")
        target = rel.get("Target")
        if target and "media/" in target:
            rel_map[rId] = os.path.basename(target)

    # 2. Parse document.xml and print image positions with surrounding text
    doc_xml = z.read("word/document.xml")
    doc_tree = ET.fromstring(doc_xml)
    namespaces = {
        'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
        'r': 'http://schemas.openxmlformats.org/officeDocument/2006/relationships',
        'a': 'http://schemas.openxmlformats.org/drawingml/2006/main'
    }

    body = doc_tree.find('w:body', namespaces)
    idx = 0
    with open(r"C:\Users\Alexey\Typst\SkirmishRulesDevelopment\books\01_core_rules\extracted_raw\image_locations.txt", "w", encoding="utf-8") as out:
        for p in body.findall('.//w:p', namespaces):
            text = "".join([t.text for t in p.findall('.//w:t', namespaces) if t.text]).strip()
            drawings = p.findall('.//w:drawing', namespaces)
            for d in drawings:
                for blip in d.findall('.//a:blip', namespaces):
                    embed = blip.get(f"{{{namespaces['r']}}}embed")
                    if embed in rel_map:
                        img_file = rel_map[embed]
                        out.write(f"IMAGE: {img_file} | NEAR TEXT: {text[:80]}\n")
                        idx += 1
    print(f"Mapped {idx} image occurrences to image_locations.txt")
