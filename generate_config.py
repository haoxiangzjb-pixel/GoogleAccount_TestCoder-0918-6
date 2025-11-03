#!/usr/bin/env python3

import random
import string
from datetime import datetime

# Definir variáveis que seriam usadas no template
app_name = 'TestApp'
version = '2.1.0'
debug = True
db_host = 'db.example.com'
db_port = 3306
db_name = 'testapp_production'
server_host = '0.0.0.0'
server_port = 9000

# Template de configuração (equivalente ao template ERB do Chef)
template = """# Arquivo de Configuração Gerado por Chef
# Criado em {timestamp}

[application]
name = {app_name}
version = {version}
debug = {debug}

[database]
host = {db_host}
port = {db_port}
name = {db_name}

[server]
host = {server_host}
port = {server_port}
"""

# Preencher o template com as variáveis
rendered_config = template.format(
    timestamp=datetime.now(),
    app_name=app_name,
    version=version,
    debug=debug,
    db_host=db_host,
    db_port=db_port,
    db_name=db_name,
    server_host=server_host,
    server_port=server_port
)

# Gerar um nome de arquivo aleatório
random_string = ''.join(random.choices(string.ascii_uppercase + string.digits, k=8))
output_file = f"/workspace/config_{random_string}.conf"

# Escrever o conteúdo no arquivo
with open(output_file, 'w') as f:
    f.write(rendered_config)

print(f"Arquivo de configuração gerado: {output_file}")

# Exibir o conteúdo do arquivo gerado
with open(output_file, 'r') as f:
    content = f.read()
    print("\nConteúdo do arquivo:")
    print(content)