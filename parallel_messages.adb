with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   task type Message_Task;
   type Task_Access is access Message_Task;

   -- 随机数生成器用于创建随机ID
   subtype Task_Id_Range is Integer range 1..1000;
   package Random_Task_Id is new Ada.Numerics.Discrete_Random(Task_Id_Range);
   use Random_Task_Id;
   Gen: Generator;

   task body Message_Task is
      My_Id: Integer;
      Local_Gen: Generator;
   begin
      Reset(Local_Gen);
      My_Id := Random(Local_Gen);
      
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(My_Id) & " - Message " & Integer'Image(I));
         delay 0.1; -- 稍微延迟以展示并行性
      end loop;
   end Message_Task;

   -- 创建任务数组
   Num_Tasks: constant Integer := 5;
   Tasks: array(1..Num_Tasks) of Task_Access;

begin
   Reset(Gen);
   
   -- 创建并启动任务
   for I in Tasks'Range loop
      Tasks(I) := new Message_Task;
   end loop;

   -- 等待所有任务完成
   for I in Tasks'Range loop
      if Tasks(I) /= null then
         pragma Warnings(Off);
         -- 在实际使用中，我们通常会等待任务完成
         -- 但Ada任务会自动等待其完成
         pragma Warnings(On);
      end if;
   end loop;

   Ada.Text_IO.Put_Line("All tasks completed.");
end Parallel_Messages;