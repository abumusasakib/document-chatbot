import os
import json
import uuid
import math
import re

def parse_markdown(file_path):
    with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    file_name = os.path.basename(file_path)
    lines = content.split('\n')
    chunks = []
    current_header = "Overview"
    current_buffer = []
    chunk_index = 0

    def flush():
        nonlocal chunk_index
        text = "\n".join(current_buffer).strip()
        if text:
            chunk_id = str(uuid.uuid4())
            chunks.append({
                "id": chunk_id,
                "text": text,
                "title": file_name,
                "header": current_header,
                "chunk_index": chunk_index,
                "source_path": file_path
            })
            chunk_index += 1
        current_buffer.clear()

    for line in lines:
        trimmed = line.strip()
        if trimmed.startswith('#'):
            if sum(len(l) for l in current_buffer) >= 300:
                flush()
            current_header = re.sub(r'^#+\s*', '', trimmed)
        
        current_buffer.append(line)
        if sum(len(l) for l in current_buffer) >= 1200:
            flush()

    flush()
    return chunks

def build_index_json(chunks, index_name="document_index"):
    nodes_dict = {}
    doc_id_dict = {}
    docs = {}
    
    doc_id = str(uuid.uuid4())
    doc_nodes = []

    for c in chunks:
        cid = c["id"]
        nodes_dict[cid] = cid
        doc_nodes.append(cid)
        docs[cid] = {
            "text": c["text"],
            "doc_id": doc_id,
            "extra_info": {
                "title": c["title"],
                "header": c["header"],
                "source_path": c["source_path"],
                "chunk_index": c["chunk_index"]
            }
        }
    
    doc_id_dict[doc_id] = doc_nodes

    return {
        "index_struct": {
            "__type__": "simple_dict",
            "__data__": {
                "index_id": str(uuid.uuid4()),
                "index_name": index_name,
                "summary": f"Knowledge index for {index_name}",
                "nodes_dict": nodes_dict,
                "doc_id_dict": doc_id_dict,
                "embeddings_dict": {}
            }
        },
        "docstore": {
            "__type__": "simple",
            "__data__": {
                "docs": docs
            }
        }
    }

def main():
    assets_dir = os.path.join(os.getcwd(), "assets", "knowledge")
    os.makedirs(assets_dir, exist_ok=True)

    sources = [
        ("shared_context", r"D:\courses\cloudcamp\SharedContext"),
        ("cloudcamp_mcp", r"D:\courses\cloudcamp\CloudCampBD-MCP")
    ]

    all_chunks = []
    catalog = []

    for source_name, folder_path in sources:
        if not os.path.exists(folder_path):
            print(f"Folder not found: {folder_path}")
            continue

        SKIP_DIRS = {'node_modules', '.git', 'dist', 'build', '.next', '__pycache__', '.venv'}
        folder_chunks = []
        for root, dirs, files in os.walk(folder_path):
            dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
            for file in files:
                if file.endswith(('.md', '.txt')):
                    full_p = os.path.join(root, file)
                    c = parse_markdown(full_p)
                    folder_chunks.extend(c)
        
        index_data = build_index_json(folder_chunks, index_name=source_name)
        out_path = os.path.join(assets_dir, f"index_{source_name}.json")
        with open(out_path, 'w', encoding='utf-8') as f:
            json.dump(index_data, f, indent=2)
        
        print(f"Wrote {len(folder_chunks)} chunks to {out_path}")
        all_chunks.extend(folder_chunks)
        catalog.append({
            "name": source_name,
            "file": f"assets/knowledge/index_{source_name}.json",
            "chunk_count": len(folder_chunks)
        })

    # Combined master index
    master_index = build_index_json(all_chunks, index_name="master_cloudcamp_index")
    master_path = os.path.join(assets_dir, "index.json")
    with open(master_path, 'w', encoding='utf-8') as f:
        json.dump(master_index, f, indent=2)
    print(f"Wrote master index with {len(all_chunks)} chunks to {master_path}")

    # Write manifest catalog
    manifest_path = os.path.join(assets_dir, "manifest.json")
    with open(manifest_path, 'w', encoding='utf-8') as f:
        json.dump({
            "catalog": catalog,
            "master": "assets/knowledge/index.json",
            "total_chunks": len(all_chunks)
        }, f, indent=2)
    print(f"Wrote catalog to {manifest_path}")

if __name__ == '__main__':
    main()
