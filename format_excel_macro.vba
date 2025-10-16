' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    Columns("A:Z").AutoFit
    
    ' Add borders to the used range
    Dim ws As Worksheet
    Set ws = ActiveSheet
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format the first column as a special identifier column
    Columns("A:A").ColumnWidth = 15
    
    ' Format alternating row colors
    Dim lastRow As Long
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub