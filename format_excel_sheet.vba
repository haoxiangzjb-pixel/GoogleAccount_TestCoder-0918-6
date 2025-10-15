Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Disable screen updating for faster execution
    Application.ScreenUpdating = False
    
    ' Format header row (Row 1)
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Format the first column (A) if it exists
    If Columns.Count >= 1 Then
        Columns(1).ColumnWidth = 20
    End If
    
    ' Add borders to used range
    With ActiveSheet.UsedRange
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format any numeric cells with currency format
    Dim cell As Range
    For Each cell In ActiveSheet.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" And Not IsDate(cell.Value) Then
            If cell.Value > 1000 Then ' Only format larger numbers as currency
                cell.NumberFormat = "$#,##0.00"
            Else
                cell.NumberFormat = "#,##0.00"
            End If
        End If
    Next cell
    
    ' Enable autofilter on the header row
    ActiveSheet.Range("A1").CurrentRegion.AutoFilter
    
    ' Re-enable screen updating
    Application.ScreenUpdating = True
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub