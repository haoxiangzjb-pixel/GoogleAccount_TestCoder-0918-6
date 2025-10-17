' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format currency columns (assuming columns with "Price" or "Cost" in header)
    Dim col As Long
    For col = 1 To ws.UsedRange.Columns.Count
        If InStr(UCase(ws.Cells(1, col).Value), "PRICE") > 0 Or _
           InStr(UCase(ws.Cells(1, col).Value), "COST") > 0 Or _
           InStr(UCase(ws.Cells(1, col).Value), "AMOUNT") > 0 Then
            ws.Columns(col).NumberFormat = "$#,##0.00"
        End If
    Next col
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub