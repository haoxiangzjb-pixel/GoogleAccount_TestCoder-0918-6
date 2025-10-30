# Exemplo de Uso de Arrays em VBA para Dados de Planilha

Este repositório contém exemplos de código VBA que demonstram como usar arrays para armazenar dados de planilhas e salvar esses dados em arquivos com nomes aleatórios.

## Arquivos Incluídos

1. `planilha_array.vba` - Código VBA básico demonstrando o conceito
2. `ExemploArrayPlanilha.vba` - Módulo VBA completo com funções adicionais

## Como Usar

### No Microsoft Excel:

1. Abra o Excel e pressione `ALT + F11` para abrir o Editor do VBA
2. No menu `Inserir`, selecione `Módulo`
3. Cole o código desejado no módulo
4. Execute as sub-rotinas conforme necessário:
   - `PreencherDadosExemplo()` - Preenche a planilha com dados de exemplo
   - `ArmazenarDadosEmArrayESalvar()` - Armazena dados da planilha em um array e salva em arquivo
   - `ExemploArrayDinamico()` - Demonstração adicional de uso de arrays

## Funcionalidades

- Leitura de dados de uma planilha para um array bidimensional
- Geração de nome aleatório para o arquivo de saída (com timestamp)
- Salvamento dos dados em arquivo de texto
- Verificação de existência de dados antes do processamento
- Tratamento de erros básicos

## Estrutura do Código

O código principal realiza as seguintes operações:

1. Determina o intervalo de dados na planilha ativa
2. Cria um array dimensionado adequadamente
3. Preenche o array com os valores da planilha
4. Gera um nome aleatório para o arquivo de saída
5. Salva os dados do array em um arquivo de texto
6. Exibe mensagem de confirmação

## Observações

- O nome do arquivo de saída inclui um número aleatório e um timestamp para garantir unicidade
- Os arquivos são salvos na mesma pasta do arquivo Excel ativo
- O código é compatível com Excel 2007 ou superior