with Ada.Text_IO;

procedure Parallel_Tasks is
   task Task_1;
   task Task_2;
   task Task_3;

   task body Task_1 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 1: Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Task_1;

   task body Task_2 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 2: Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Task_2;

   task body Task_3 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 3: Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Task_3;

begin
   Ada.Text_IO.Put_Line("Main program starting...");
   delay 1.0;  -- 等待所有任务完成
   Ada.Text_IO.Put_Line("Main program ending...");
end Parallel_Tasks;