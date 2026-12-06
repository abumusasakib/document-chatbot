import os

root_dir = 'lib'
count = 0
for dirpath, _, filenames in os.walk(root_dir):
    for f in filenames:
        if f.endswith('.dart'):
            p = os.path.join(dirpath, f)
            with open(p, 'r', encoding='utf-8', errors='ignore') as file:
                content = file.read()
            if 'package:chatbot_mobile/' in content:
                new_content = content.replace('package:chatbot_mobile/', 'package:document_chatbot/')
                with open(p, 'w', encoding='utf-8') as file:
                    file.write(new_content)
                count += 1
print(f'Replaced in {count} files.')
