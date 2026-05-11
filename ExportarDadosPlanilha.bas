'===============================================================================
' Módulo VBA: Armazenar dados de planilha em array e salvar em arquivo com nome aleatório
'===============================================================================

Option Explicit

' Função principal que lê dados da planilha, armazena em array e salva em arquivo
Sub SalvarDadosEmArquivoAleatorio()
    Dim ws As Worksheet
    Dim dadosArray() As Variant
    Dim ultimoLinha As Long
    Dim ultimaColuna As Long
    Dim nomeArquivo As String
    Dim caminhoPasta As String
    Dim i As Long, j As Long
    Dim conteudo As String
    
    ' Define a planilha ativa (ou altere para o nome específico)
    Set ws = ThisWorkbook.Worksheets(1)
    
    ' Encontra o último linha e coluna com dados
    ultimoLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Redimensiona o array para armazenar todos os dados
    ReDim dadosArray(1 To ultimoLinha, 1 To ultimaColuna)
    
    ' Lê os dados da planilha para o array
    For i = 1 To ultimoLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gera nome aleatório para o arquivo
    nomeArquivo = GerarNomeAleatorio()
    
    ' Define o caminho da pasta (mesma pasta do workbook atual)
    caminhoPasta = ThisWorkbook.Path & "\"
    
    ' Se a pasta estiver vazia (workbook não salvo), usa a pasta de documentos
    If caminhoPasta = "\" Then
        caminhoPasta = CreateObject("WScript.Shell").SpecialFolders("MyDocuments") & "\"
    End If
    
    ' Constrói o conteúdo do arquivo (formato CSV)
    conteudo = ""
    For i = 1 To ultimoLinha
        For j = 1 To ultimaColuna
            conteudo = conteudo & CStr(dadosArray(i, j))
            If j < ultimaColuna Then
                conteudo = conteudo & ";"
            End If
        Next j
        conteudo = conteudo & vbCrLf
    Next i
    
    ' Salva o arquivo com nome aleatório
    Call SalvarArquivo(caminhoPasta & nomeArquivo & ".txt", conteudo)
    
    MsgBox "Dados salvos com sucesso!" & vbCrLf & _
           "Arquivo: " & nomeArquivo & ".txt" & vbCrLf & _
           "Caminho: " & caminhoPasta & vbCrLf & _
           "Total de linhas: " & ultimoLinha & vbCrLf & _
           "Total de colunas: " & ultimaColuna, vbInformation, "Sucesso"
    
    ' Limpa a memória
    Erase dadosArray
End Sub

' Função para gerar nome aleatório
Function GerarNomeAleatorio() As String
    Dim timestamp As String
    Dim numeroAleatorio As Long
    Dim guid As String
    
    ' Usa timestamp + número aleatório para garantir unicidade
    timestamp = Format(Now, "yyyymmdd_hhnnss")
    numeroAleatorio = Int((999999 * Rnd) + 1)
    
    ' Retorna o nome no formato: DATA_HORA_ALEATORIO
    GerarNomeAleatorio = "dados_" & timestamp & "_" & numeroAleatorio
End Function

' Sub-rotina para salvar conteúdo em arquivo texto
Sub SalvarArquivo(caminhoCompleto As String, conteudo As String)
    Dim numArquivo As Integer
    
    ' Obtém número de arquivo disponível
    numArquivo = FreeFile
    
    ' Abre o arquivo para escrita
    Open caminhoCompleto For Output As #numArquivo
    
    ' Escreve o conteúdo
    Print #numArquivo, conteudo;
    
    ' Fecha o arquivo
    Close #numArquivo
End Sub

'===============================================================================
' Versão alternativa: Usando array bidimensional direto do Range (mais eficiente)
'===============================================================================

Sub SalvarDadosRapido()
    Dim ws As Worksheet
    Dim dadosArray As Variant
    Dim nomeArquivo As String
    Dim caminhoPasta As String
    Dim i As Long, j As Long
    Dim conteudo As String
    Dim ultimoLinha As Long, ultimaColuna As Long
    
    Set ws = ThisWorkbook.Worksheets(1)
    
    ' Encontra limites dos dados
    ultimoLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Lê todo o range diretamente para o array (muito mais rápido!)
    dadosArray = ws.Range(ws.Cells(1, 1), ws.Cells(ultimoLinha, ultimaColuna)).Value
    
    ' Gera nome aleatório
    Randomize ' Inicializa gerador de números aleatórios
    nomeArquivo = GerarNomeAleatorio()
    
    ' Define caminho
    caminhoPasta = ThisWorkbook.Path & "\"
    If caminhoPasta = "\" Then
        caminhoPasta = CreateObject("WScript.Shell").SpecialFolders("MyDocuments") & "\"
    End If
    
    ' Constrói conteúdo
    conteudo = ConverterArrayParaTexto(dadosArray)
    
    ' Salva arquivo
    Call SalvarArquivo(caminhoPasta & nomeArquivo & ".txt", conteudo)
    
    MsgBox "Dados salvos rapidamente!" & vbCrLf & _
           "Arquivo: " & nomeArquivo & ".txt" & vbCrLf & _
           "Registros: " & UBound(dadosArray, 1), vbInformation, "Concluído"
    
    Erase dadosArray
End Sub

' Função auxiliar para converter array em texto formatado
Function ConverterArrayParaTexto(arr As Variant) As String
    Dim i As Long, j As Long
    Dim resultado As String
    Dim colunas As Long, linhas As Long
    
    linhas = UBound(arr, 1)
    colunas = UBound(arr, 2)
    
    resultado = ""
    
    For i = 1 To linhas
        For j = 1 To colunas
            resultado = resultado & CStr(arr(i, j))
            If j < colunas Then
                resultado = resultado & ";"
            End If
        Next j
        If i < linhas Then
            resultado = resultado & vbCrLf
        End If
    Next i
    
    ConverterArrayParaTexto = resultado
End Function

'===============================================================================
' Exemplo de uso com dados específicos (colunas A até E)
'===============================================================================

Sub SalvarColunasEspecificas()
    Dim ws As Worksheet
    Dim dadosArray As Variant
    Dim nomeArquivo As String
    Dim rng As Range
    
    Set ws = ThisWorkbook.Worksheets(1)
    
    ' Define o range específico (ex: A1:E100)
    Set rng = ws.Range("A1:E" & ws.Cells(ws.Rows.Count, "A").End(xlUp).Row)
    
    ' Carrega dados no array
    dadosArray = rng.Value
    
    ' Gera nome único usando GUID (mais seguro para evitar duplicatas)
    nomeArquivo = "export_" & CreateGUID()
    
    ' Salva usando a função padrão
    Call SalvarArquivo(ThisWorkbook.Path & "\" & nomeArquivo & ".csv", _
                       ConverterArrayParaTexto(dadosArray))
    
    MsgBox "Exportação concluída: " & nomeArquivo & ".csv", vbInformation
End Sub

' Função para criar GUID único
Function CreateGUID() As String
    Dim obj As Object
    Set obj = CreateObject("Scriptlet.TypeLib")
    CreateGUID = Left(obj.GUID, 36)
End Function
