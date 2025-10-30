with Generic_List_Pkg;
with Ada.Text_IO; use Ada.Text_IO;

procedure Demo is
    package Integer_Lists is new Generic_List_Pkg(Integer);
    use Integer_Lists;
    
    My_List : List := Create;
begin
    Put_Line("Demonstrating the generic list package:");
    
    -- Test with integers
    Put_Line("Adding integers 1, 2, 3, 4, 5 to the list...");
    Append(My_List, 1);
    Append(My_List, 2);
    Append(My_List, 3);
    Append(My_List, 4);
    Append(My_List, 5);
    
    Put_Line("List length: " & Natural'Image(Length(My_List)));
    Put_Line("Is empty: " & Boolean'Image(Is_Empty(My_List)));
    
    Put_Line("Getting elements:");
    for I in 0 .. Length(My_List) - 1 loop
        Put_Line("Element at index" & Natural'Image(I) & ": " & Integer'Image(Get(My_List, I)));
    end loop;
    
    Put_Line("Setting element at index 2 to 99...");
    Set(My_List, 2, 99);
    Put_Line("New value at index 2: " & Integer'Image(Get(My_List, 2)));
    
    Put_Line("Removing element at index 1...");
    Remove(My_List, 1);
    Put_Line("New list length: " & Natural'Image(Length(My_List)));
    
    Put_Line("Final list contents:");
    for I in 0 .. Length(My_List) - 1 loop
        Put_Line("Element at index" & Natural'Image(I) & ": " & Integer'Image(Get(My_List, I)));
    end loop;
    
    Put_Line("Clearing the list...");
    Clear(My_List);
    Put_Line("List length after clearing: " & Natural'Image(Length(My_List)));
    Put_Line("Is empty after clearing: " & Boolean'Image(Is_Empty(My_List)));
    
    -- Test with strings as well
    Put_Line("");
    Put_Line("Testing with strings:");
    package String_Lists is new Generic_List_Pkg(String);
    use String_Lists;
    
    String_List : List := Create;
    Append(String_List, "Hello");
    Append(String_List, "World");
    Append(String_List, "Ada");
    
    for I in 0 .. Length(String_List) - 1 loop
        Put_Line("String at index" & Natural'Image(I) & ": " & Get(String_List, I));
    end loop;
    
    Put_Line("Demo completed successfully!");
end Demo;