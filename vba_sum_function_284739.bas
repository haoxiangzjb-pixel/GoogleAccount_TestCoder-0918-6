' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative function using Excel's built-in SUM if you want a wrapper
Function SumCellsSimple(rng As Range) As Double
    SumCellsSimple = Application.WorksheetFunction.Sum(rng)
End Function

' Example subroutine to demonstrate usage
Sub ExampleUsage()
    ' Example: Use the function to sum cells A1:A10
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "The sum is: " & result
End Sub