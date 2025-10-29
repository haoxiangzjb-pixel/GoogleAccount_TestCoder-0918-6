import random
import string
import os

def generate_random_vba_file():
    # VBA macro content
    vba_content = '''Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' Format Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    Dim i As Long
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray for even rows
        End If
    Next i
    
    ' Add borders to the data range
    ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format the first column as needed (example: make it wider)
    ws.Columns(1).ColumnWidth = 15
    
    ' Format numbers in the sheet (if any)
    Dim rng As Range
    Set rng = ws.Range(ws.Cells(2, 1), ws.Cells(lastRow, lastCol))
    rng.NumberFormat = "General"
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub'''

    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
    
    # Write the VBA content to the randomly named file
    with open(random_name, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba_file()