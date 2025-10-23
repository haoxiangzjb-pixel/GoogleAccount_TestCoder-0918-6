Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' Format Excel sheet with various formatting options
    
    ' Format headers (Row 1)
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Format alternate rows
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    
    Dim i As Long
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray for even rows
        End If
    Next i
    
    ' Add borders to the data range
    With Range(Cells(1, 1), Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format the first column as different color
    If lastCol >= 1 Then
        Columns(1).Interior.Color = RGB(217, 225, 242) ' Light blue for first column
        Columns(1).Font.Bold = True
    End If
    
    MsgBox "Excel sheet formatted successfully!", vbInformation
End Sub