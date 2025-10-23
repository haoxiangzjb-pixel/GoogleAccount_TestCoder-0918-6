Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column as an example
    ws.Columns(1).ColumnWidth = 20
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternating rows for better readability
    Dim lastRow As Long
    Dim i As Long
    lastRow = ws.UsedRange.Rows.Count
    
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub