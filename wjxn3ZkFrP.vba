Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming row 1 contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format the entire sheet with borders
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming dates might be in columns with "date" in the header)
    Dim cell As Range
    For Each cell In ws.Rows(1).UsedRange
        If InStr(LCase(cell.Value), "date") > 0 Then
            ws.Columns(cell.Column).NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format currency columns if any (assuming currency might be in columns with "$" or "amount" in the header)
    For Each cell In ws.Rows(1).UsedRange
        If InStr(LCase(cell.Value), "amount") > 0 Or InStr(LCase(cell.Value), "price") > 0 Or InStr(LCase(cell.Value), "cost") > 0 Then
            ' Find the data range under this header (excluding header row)
            Dim dataRange As Range
            Set dataRange = ws.Range(cell.Offset(1, 0), ws.Cells(ws.Rows.Count, cell.Column).End(xlUp))
            dataRange.NumberFormat = "$#,##0.00"
        End If
    Next cell
    
    MsgBox "Sheet formatting completed successfully!", vbInformation
End Sub