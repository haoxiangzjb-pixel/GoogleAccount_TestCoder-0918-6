Attribute VB_Name = "FormatMacro"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers in row 1
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Apply borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format column A with a different background
    With ws.Columns(1)
        .Interior.Color = RGB(217, 225, 242) ' Light blue
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format any cells with numbers to have 2 decimal places
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If cell.Value <> Int(cell.Value) Then
                cell.NumberFormat = "0.00"
            End If
        End If
    Next cell
    
    ' Add a title at the top of the sheet
    ws.Range("A1").Select
    ws.Range("A1").Value = "FORMATTED DATA"
    ws.Range("A1").Font.Size = 14
    ws.Range("A1").Font.Bold = True
    
    ' Merge and center the title across the top
    ws.Range("A1", ws.Cells(1, ws.Columns.Count).End(xlToLeft).Address).Merge
    ws.Range("A1").HorizontalAlignment = xlCenter
    
    MsgBox "Sheet formatting completed successfully!", vbInformation
End Sub