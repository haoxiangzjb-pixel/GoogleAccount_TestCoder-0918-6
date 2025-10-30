#!/usr/bin/env python3

import random
import string
import os
from datetime import datetime

# Ler o template
with open('/workspace/chef_cookbook/templates/config.erb', 'r') as f:
    template_content = f.read()

# Variáveis para substituir no template
server_name = 'myserver'
port = 8080
database_host = 'localhost'
debug_mode = True
generated_at = datetime.now()

# Gerar um nome aleatório para o arquivo de configuração
random_name = "config_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))

# Substituir as variáveis no template
rendered_content = template_content.replace('<%= @server_name %>', str(server_name))
rendered_content = rendered_content.replace('<%= @port %>', str(port))
rendered_content = rendered_content.replace('<%= @database_host %>', str(database_host))
rendered_content = rendered_content.replace('<%= @debug_mode %>', str(debug_mode))
rendered_content = rendered_content.replace('<%= Time.now %>', str(generated_at))

# Salvar o arquivo gerado com o nome aleatório
output_file = f"/workspace/{random_name}.conf"
with open(output_file, 'w') as f:
    f.write(rendered_content)

print(f"Arquivo de configuração gerado com sucesso: {output_file}")