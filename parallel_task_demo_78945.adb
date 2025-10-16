with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Calendar;

procedure parallel_task_demo_78945 is

   task Printer_1;
   task Printer_2;
   task Printer_3;

   task body Printer_1 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 1: Message " & Integer'Image(I));
         delay 0.5;
      end loop;
   end Printer_1;

   task body Printer_2 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 2: Message " & Integer'Image(I));
         delay 0.7;
      end loop;
   end Printer_2;

   task body Printer_3 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 3: Message " & Integer'Image(I));
         delay 0.3;
      end loop;
   end Printer_3;

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   Ada.Text_IO.Put_Line("All tasks completed!");
end parallel_task_demo_78945;