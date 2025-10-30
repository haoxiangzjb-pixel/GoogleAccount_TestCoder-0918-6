with Ada.Unchecked_Deallocation;

package body Generic_List_Pkg is
    
    function Create return List is
        Result : List;
    begin
        return Result;
    end Create;
    
    procedure Append(L : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => null);
        Current : Node_Ptr := L.Head;
    begin
        if L.Head = null then
            L.Head := New_Node;
        else
            while Current.Next /= null loop
                Current := Current.Next;
            end loop;
            Current.Next := New_Node;
        end if;
        L.Size := L.Size + 1;
    end Append;
    
    function Get(L : in List; Index : in Natural) return Item_Type is
        Current : Node_Ptr := L.Head;
        Counter : Natural := 0;
    begin
        if Index >= L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        return Current.Data;
    end Get;
    
    procedure Set(L : in out List; Index : in Natural; Item : in Item_Type) is
        Current : Node_Ptr := L.Head;
        Counter : Natural := 0;
    begin
        if Index >= L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        Current.Data := Item;
    end Set;
    
    function Length(L : in List) return Natural is
    begin
        return L.Size;
    end Length;
    
    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;
    
    procedure Remove(L : in out List; Index : in Natural) is
        Current : Node_Ptr := L.Head;
        Previous : Node_Ptr := null;
        Counter : Natural := 0;
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
        Temp : Node_Ptr;
    begin
        if Index >= L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        if Index = 0 then
            Temp := L.Head;
            L.Head := L.Head.Next;
            Free(Temp);
        else
            Previous := L.Head;
            Current := L.Head.Next;
            Counter := 1;
            
            while Counter < Index loop
                Previous := Current;
                Current := Current.Next;
                Counter := Counter + 1;
            end loop;
            
            Previous.Next := Current.Next;
            Free(Current);
        end if;
        
        L.Size := L.Size - 1;
    end Remove;
    
    procedure Clear(L : in out List) is
        Current : Node_Ptr := L.Head;
        Next : Node_Ptr;
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
    begin
        while Current /= null loop
            Next := Current.Next;
            Free(Current);
            Current := Next;
        end loop;
        L.Head := null;
        L.Size := 0;
    end Clear;

end Generic_List_Pkg;