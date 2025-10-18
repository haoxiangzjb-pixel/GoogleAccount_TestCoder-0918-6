package body Calculations_Pkg is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      if Exponent < 0 then
         raise Constraint_Error with "Negative exponents not supported";
      end if;
      
      for I in 1..Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial of negative number not defined";
      end if;
      
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Modulo(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Modulo by zero";
      end if;
      return A mod B;
   end Modulo;

   function Square_Root(N : Integer) return Float is
      Result : Float;
      X : Float := Float(N);
      I : Integer;
   begin
      if N < 0 then
         raise Constraint_Error with "Square root of negative number not defined";
      end if;
      
      -- Using Newton's method for approximation
      Result := X;
      for I in 1..10 loop
         Result := 0.5 * (Result + X / Result);
      end loop;
      return Result;
   end Square_Root;
end Calculations_Pkg;