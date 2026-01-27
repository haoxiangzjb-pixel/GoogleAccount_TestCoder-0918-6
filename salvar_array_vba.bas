Sub SalvarDadosComArray()
    Dim ws As Worksheet
    Dim ultimoLinha As Long, ultimoColuna As Long
    Dim dadosArray() As Variant
    Dim caminhoSalvar As String
    Dim nomeArquivo As String
    Dim i As Long, j As Long
    
    ' Configurar a planilha de origem
    Set ws = ThisWorkbook.Sheets("Sheet1") ' Altere conforme necessário
    
    ' Encontrar o último número da linha e coluna com dados
    ultimoLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimoColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Verificar se há dados
    If ultimoLinha < 2 Then
        MsgBox "Não há dados para salvar!", vbExclamation
        Exit Sub
    End If
    
    ' Redimensionar o array para armazenar os dados
    ReDim dadosArray(1 To ultimoLinha, 1 To ultimoColuna)
    
    ' Carregar dados da planilha para o array
    For i = 1 To ultimoLinha
        For j = 1 To ultimoColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    nomeArquivo = "Dados_" & Format(Now, "YYYYMMDD_HHMMSS") & "_" & Int(Rnd * 10000) & ".xlsx"
    
    ' Criar novo workbook para salvar os dados
    Dim novoWb As Workbook
    Set novoWb = Workbooks.Add
    
    ' Colocar cabeçalhos (se existirem)
    If ultimoLinha >= 1 Then
        For j = 1 To ultimoColuna
            novoWb.Sheets(1).Cells(1, j).Value = ws.Cells(1, j).Value
        Next j
    End If
    
    ' Escrever dados do array para o novo workbook
    For i = 2 To ultimoLinha
        For j = 1 To ultimoColuna
            novoWb.Sheets(1).Cells(i, j).Value = dadosArray(i, j)
        Next j
    Next i
    
    ' Definir caminho para salvar (pasta atual do workbook)
    caminhoSalvar = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar o novo arquivo
    On Error Resume Next
    novoWb.SaveAs Filename:=caminhoSalvar, FileFormat:=xlOpenXMLWorkbook
    If Err.Number <> 0 Then
        MsgBox "Erro ao salvar arquivo: " & Err.Description, vbCritical
        novoWb.Close False
        Exit Sub
    End If
    On Error GoTo 0
    
    ' Fechar o novo workbook
    novoWb.Close False
    
    ' Liberar memória
    Erase dadosArray
    
    MsgBox "Arquivo salvo com sucesso!" & vbCrLf & _
           "Local: " & caminhoSalvar, vbInformation
End Sub

' Função para gerar string aleatória adicional
Function GerarStringAleatoria(tamanho As Integer) As String
    Dim caracteres As String
    Dim resultado As String
    Dim i As Integer
    
    caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    Randomize
    
    For i = 1 To tamanho
        resultado = resultado & Mid(caracteres, Int(Len(caracteres) * Rnd + 1), 1)
    Next i
    
    GerarStringAleatoria = resultado
End Function