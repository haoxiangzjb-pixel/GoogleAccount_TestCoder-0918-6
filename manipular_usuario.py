import json
import random
import string
import os


def salvar_usuario_dicionario(usuario_dict, diretorio_destino="./"):
    """
    Manipula um dicionário de dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        usuario_dict (dict): Dicionário contendo os dados do usuário
        diretorio_destino (str): Diretório onde o arquivo será salvo (padrão: diretório atual)
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Gerar um nome de arquivo aleatório
    nome_arquivo = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
    caminho_arquivo = os.path.join(diretorio_destino, nome_arquivo)
    
    # Salvar o dicionário em formato JSON no arquivo
    with open(caminho_arquivo, 'w', encoding='utf-8') as arquivo:
        json.dump(usuario_dict, arquivo, ensure_ascii=False, indent=4)
    
    return caminho_arquivo


def carregar_usuario_dicionario(caminho_arquivo):
    """
    Carrega os dados de usuário de um arquivo JSON.
    
    Args:
        caminho_arquivo (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário contendo os dados do usuário
    """
    with open(caminho_arquivo, 'r', encoding='utf-8') as arquivo:
        return json.load(arquivo)


# Exemplo de uso
if __name__ == "__main__":
    # Criar um dicionário com dados de exemplo
    dados_usuario = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo",
        "profissao": "Desenvolvedor"
    }
    
    # Salvar os dados em um arquivo com nome aleatório
    caminho_salvo = salvar_usuario_dicionario(dados_usuario)
    print(f"Dados do usuário salvos em: {caminho_salvo}")
    
    # Carregar os dados do arquivo
    dados_carregados = carregar_usuario_dicionario(caminho_salvo)
    print("Dados carregados do arquivo:")
    print(json.dumps(dados_carregados, indent=2, ensure_ascii=False))