Sub FormatSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet ' Or specify a sheet, e.g., Worksheets("Sheet1")

    ' Format headers in row 1
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
        .HorizontalAlignment = xlCenter
    End With

    ' Auto-fit all columns
    ws.Columns.AutoFit

    ' Format the first column (A) as an example
    With ws.Columns(1)
        .ColumnWidth = 25 ' Set a specific width
        .HorizontalAlignment = xlLeft
    End With

    ' Add borders to the used range
    ws.UsedRange.Borders.LineStyle = xlContinuous

    MsgBox "Formatting complete!"
End Sub