import toml
import datetime
import random
import string

# Gerar um nome de arquivo aleatório com extensão .toml
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.toml'

# Criar um dicionário com um valor datetime
data = {
    'config_time': datetime.datetime.now()
}

# Escrever os dados em formato TOML no arquivo
with open(random_filename, 'w') as f:
    toml.dump(data, f)

print(f"Arquivo TOML gerado: {random_filename}")