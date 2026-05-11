Attribute VB_Name = "SumCellsModule"
Option Explicit

' Функция для вычисления суммы ячеек в указанном диапазоне
Function SumCells(rng As Range) As Double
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

' Пример использования функции
Sub TestSumCells()
    Dim result As Double
    Dim testRange As Range
    
    ' Установите диапазон для тестирования
    Set testRange = ThisWorkbook.Sheets(1).Range("A1:A10")
    
    result = SumCells(testRange)
    
    MsgBox "Сумма ячеек: " & result, vbInformation, "Результат"
End Sub
