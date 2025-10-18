with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;

procedure naaQwi2fO0 is
   task type Print_Task;
   task body Print_Task is
      package Random_Generator renames Ada.Numerics.Float_Random;
      Gen : Random_Generator.Generator;
      Rand_Num : Float;
   begin
      Random_Generator.Reset(Gen);
      Rand_Num := Random_Generator.Random(Gen);
      
      for I in 1..5 loop
         Put_Line("Task " & Integer'Image(Print_Task'Identity) & " - Message " & Integer'Image(I) & 
                  " with random value: " & Float'Image(Rand_Num));
         delay 0.1; -- 短暂延迟以允许其他任务运行
      end loop;
   end Print_Task;
   
   Task1 : Print_Task;
   Task2 : Print_Task;
   Task3 : Print_Task;
begin
   Put_Line("Main program started");
   delay 1.0; -- 等待所有任务完成
   Put_Line("Main program ending");
end naaQwi2fO0;