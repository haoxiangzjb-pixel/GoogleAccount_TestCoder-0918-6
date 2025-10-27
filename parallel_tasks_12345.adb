with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; 

procedure parallel_tasks_12345 is

   task type Printer_Task;
   
   task body Printer_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Put_Line("Task " & Ada.Task_Identification.Image(Task_Id) & " printing message " & Integer'Image(I));
         delay 0.1; -- Small delay to allow other tasks to run
      end loop;
   end Printer_Task;

   -- Create multiple tasks
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Put_Line("Main program waiting for tasks to complete...");
   
   -- The main program waits for all tasks to complete implicitly
   Put_Line("All tasks completed!");
end parallel_tasks_12345;