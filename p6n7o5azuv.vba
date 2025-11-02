Sub FillCellsUsingLoops()
    Dim i As Integer
    Dim j As Integer
    Dim ws As Worksheet
    
    ' Get the active worksheet or create a new one
    Set ws = ActiveSheet
    
    ' Fill cells with numbers using nested loops
    For i = 1 To 10 ' Rows
        For j = 1 To 5 ' Columns
            ws.Cells(i, j).Value = "Row " & i & " Col " & j
        Next j
    Next i
    
    ' Fill another section with random numbers
    For i = 12 To 21
        For j = 1 To 3
            ws.Cells(i, j).Value = Int(Rnd() * 100) ' Random number between 0-99
        Next j
    Next i
    
    ' Fill a diagonal with special values
    For i = 23 To 32
        ws.Cells(i, i - 22).Value = "Diagonal " & (i - 22)
    Next i
    
    MsgBox "Cells filled successfully using loops!"
End Sub