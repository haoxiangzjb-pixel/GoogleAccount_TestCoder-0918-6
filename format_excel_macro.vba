Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255)   ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format numbers in columns with currency or number formatting
    Dim rng As Range
    Dim cell As Range
    Set rng = ws.UsedRange
    
    For Each cell In rng
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If cell.Value > 1000 Then
                cell.NumberFormat = "$#,##0.00"
            Else
                cell.NumberFormat = "#,##0.00"
            End If
        End If
    Next cell
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub