import random
import string
import os

def generate_random_vba_file():
    # VBA code content
    vba_code = '''Sub FillCellsUsingLoops()
    Dim i As Integer
    Dim j As Integer
    Dim ws As Worksheet
    
    ' Get the active worksheet or create a new one
    Set ws = ActiveSheet
    
    ' Fill cells with numbers using nested loops
    For i = 1 To 10 ' Rows
        For j = 1 To 5 ' Columns
            ws.Cells(i, j).Value = "Row " & i & " Col " & j
        Next j
    Next i
    
    ' Fill another section with random numbers
    For i = 12 To 21
        For j = 1 To 3
            ws.Cells(i, j).Value = Int(Rnd() * 100) ' Random number between 0-99
        Next j
    Next i
    
    ' Fill a diagonal with special values
    For i = 23 To 32
        ws.Cells(i, i - 22).Value = "Diagonal " & (i - 22)
    Next i
    
    MsgBox "Cells filled successfully using loops!"
End Sub'''

    # Generate a random file name with .vba extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.vba'
    
    # Write the VBA code to the randomly named file
    with open(f'/workspace/{random_name}', 'w') as file:
        file.write(vba_code)
    
    print(f"VBA file saved as: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba_file()