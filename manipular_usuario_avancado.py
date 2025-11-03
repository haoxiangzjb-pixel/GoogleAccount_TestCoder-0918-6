import json
import random
import string
import os
from typing import Dict, Any, Optional


def manipular_salvar_usuario(usuario_dict: Dict[str, Any], 
                           diretorio_destino: str = "./", 
                           prefixo: Optional[str] = None) -> str:
    """
    Manipula um dicionário de dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        usuario_dict (dict): Dicionário contendo os dados do usuário
        diretorio_destino (str): Diretório onde o arquivo será salvo (padrão: diretório atual)
        prefixo (str, optional): Prefixo opcional para o nome do arquivo
    
    Returns:
        str: Caminho completo do arquivo salvo
    
    Raises:
        ValueError: Se o dicionário não contiver dados válidos
        IOError: Se houver erro ao escrever o arquivo
    """
    if not isinstance(usuario_dict, dict) or not usuario_dict:
        raise ValueError("O dicionário do usuário deve ser um dicionário não vazio")
    
    # Validar se o diretório existe
    if not os.path.isdir(diretorio_destino):
        raise ValueError(f"O diretório de destino '{diretorio_destino}' não existe")
    
    # Gerar um nome de arquivo aleatório com ou sem prefixo
    sufixo_aleatorio = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    nome_arquivo = f"{prefixo}_{sufixo_aleatorio}.json" if prefixo else f"{sufixo_aleatorio}.json"
    caminho_arquivo = os.path.join(diretorio_destino, nome_arquivo)
    
    # Salvar o dicionário em formato JSON no arquivo
    try:
        with open(caminho_arquivo, 'w', encoding='utf-8') as arquivo:
            json.dump(usuario_dict, arquivo, ensure_ascii=False, indent=4)
    except IOError as e:
        raise IOError(f"Erro ao escrever o arquivo: {e}")
    
    return caminho_arquivo


def carregar_usuario_dicionario(caminho_arquivo: str) -> Dict[str, Any]:
    """
    Carrega os dados de usuário de um arquivo JSON.
    
    Args:
        caminho_arquivo (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário contendo os dados do usuário
    """
    if not os.path.isfile(caminho_arquivo):
        raise FileNotFoundError(f"O arquivo '{caminho_arquivo}' não existe")
    
    try:
        with open(caminho_arquivo, 'r', encoding='utf-8') as arquivo:
            return json.load(arquivo)
    except json.JSONDecodeError as e:
        raise ValueError(f"O arquivo '{caminho_arquivo}' não contém um JSON válido: {e}")


def atualizar_dados_usuario(caminho_arquivo: str, novos_dados: Dict[str, Any]) -> Dict[str, Any]:
    """
    Atualiza os dados existentes de um usuário em um arquivo.
    
    Args:
        caminho_arquivo (str): Caminho do arquivo com os dados atuais
        novos_dados (dict): Dicionário com os novos dados a serem atualizados
    
    Returns:
        dict: Dicionário atualizado
    """
    dados_existentes = carregar_usuario_dicionario(caminho_arquivo)
    dados_existentes.update(novos_dados)
    
    # Salvar os dados atualizados no mesmo arquivo
    with open(caminho_arquivo, 'w', encoding='utf-8') as arquivo:
        json.dump(dados_existentes, arquivo, ensure_ascii=False, indent=4)
    
    return dados_existentes


# Exemplo de uso
if __name__ == "__main__":
    # Criar um dicionário com dados de exemplo
    dados_usuario = {
        "nome": "Maria Oliveira",
        "idade": 28,
        "email": "maria.oliveira@example.com",
        "cidade": "Rio de Janeiro",
        "profissao": "Designer"
    }
    
    try:
        # Salvar os dados em um arquivo com nome aleatório
        caminho_salvo = manipular_salvar_usuario(dados_usuario, prefixo="usuario")
        print(f"Dados do usuário salvos em: {caminho_salvo}")
        
        # Carregar os dados do arquivo
        dados_carregados = carregar_usuario_dicionario(caminho_salvo)
        print("\nDados carregados do arquivo:")
        print(json.dumps(dados_carregados, indent=2, ensure_ascii=False))
        
        # Atualizar os dados do usuário
        dados_atualizados = atualizar_dados_usuario(caminho_salvo, {"idade": 29, "cidade": "Belo Horizonte"})
        print("\nDados atualizados:")
        print(json.dumps(dados_atualizados, indent=2, ensure_ascii=False))
        
    except (ValueError, IOError) as e:
        print(f"Erro: {e}")