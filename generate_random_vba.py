import random
import string
import os

def generate_random_vba_file():
    # 生成随机文件名
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"{random_name}.vba"
    
    # VBA代码内容 - 使用循环填充Excel单元格
    vba_code = '''Sub FillCellsUsingLoop()
    ' 使用循环填充Excel单元格的VBA代码
    
    Dim i As Integer
    Dim j As Integer
    Dim ws As Worksheet
    
    ' 设置工作表（如果没有指定工作表，使用活动工作表）
    Set ws = ActiveSheet
    
    ' 使用嵌套循环填充A1到E10的单元格
    ' 外层循环控制行号
    For i = 1 To 10
        ' 内层循环控制列号
        For j = 1 To 5
            ' 在对应单元格中填入值（例如：行号*列号的乘积）
            ws.Cells(i, j).Value = i * j
        Next j
    Next i
    
    MsgBox "单元格填充完成！数据已填入A1到E10区域。"
End Sub

' 另一个示例：填充特定值
Sub FillWithTextValues()
    Dim i As Integer
    Dim ws As Worksheet
    
    Set ws = ActiveSheet
    
    ' 填充文本值
    For i = 1 To 20
        ws.Cells(i, 1).Value = "行 " & i
        ws.Cells(i, 2).Value = "值 " & (i * 2)
    Next i
    
    MsgBox "文本值填充完成！"
End Sub

' 使用For Each循环的示例
Sub FillUsingForEach()
    Dim cell As Range
    Dim rng As Range
    Dim ws As Worksheet
    
    Set ws = ActiveSheet
    ' 定义一个范围
    Set rng = ws.Range("A1:C5")
    
    ' 使用For Each循环遍历范围中的每个单元格
    For Each cell In rng
        cell.Value = "填充: " & cell.Address
    Next cell
    
    MsgBox "For Each循环填充完成！"
End Sub'''

    # 将VBA代码写入随机命名的文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(vba_code)
    
    print(f"VBA代码已保存到文件: {filename}")
    return filename

if __name__ == "__main__":
    generate_random_vba_file()