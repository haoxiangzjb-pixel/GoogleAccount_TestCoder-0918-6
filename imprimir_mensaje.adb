with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Calendar;
with Ada.Strings.Unbounded;

procedure Imprimir_Mensaje is
   use Ada.Text_IO;
   use Ada.Integer_Text_IO;
   use Ada.Calendar;
   use Ada.Strings.Unbounded;

   -- Función para generar un nombre de archivo aleatorio basado en el tiempo
   function Generar_Nombre_Aleatorio return String is
      T : Time := Clock;
      Y : Year_Number;
      M : Month_Number;
      D : Day_Number;
      H : Hour_Number;
      Min : Minute_Number;
      S : Second_Number;
      Buf : String (1 .. 20);
      Pos : Positive := 1;
   begin
      Split (T, Y, M, D, H, Min, S);
      
      -- Construir nombre: "archivo_YYYYMMDD_HHMMSS.txt"
      Buf := "archivo_";
      Pos := 9;
      
      declare
         Year_Str : String (1 .. 4);
         Month_Str : String (1 .. 2);
         Day_Str : String (1 .. 2);
         Hour_Str : String (1 .. 2);
         Min_Str : String (1 .. 2);
         Sec_Str : String (1 .. 2);
      begin
         Put (Year_Str, Y, Width => 4);
         Put (Month_Str, M, Width => 2);
         Put (Day_Str, D, Width => 2);
         Put (Hour_Str, H, Width => 2);
         Put (Min_Str, Min, Width => 2);
         Put (Sec_Str, S, Width => 2);
         
         for I in Year_Str'Range loop
            Buf (Pos) := Year_Str (I);
            Pos := Pos + 1;
         end loop;
         for I in Month_Str'Range loop
            Buf (Pos) := Month_Str (I);
            Pos := Pos + 1;
         end loop;
         for I in Day_Str'Range loop
            Buf (Pos) := Day_Str (I);
            Pos := Pos + 1;
         end loop;
         Buf (Pos) := '_';
         Pos := Pos + 1;
         for I in Hour_Str'Range loop
            Buf (Pos) := Hour_Str (I);
            Pos := Pos + 1;
         end loop;
         for I in Min_Str'Range loop
            Buf (Pos) := Min_Str (I);
            Pos := Pos + 1;
         end loop;
         for I in Sec_Str'Range loop
            Buf (Pos) := Sec_Str (I);
            Pos := Pos + 1;
         end loop;
         Buf (Pos .. Pos + 3) := ".txt";
         
         return Buf (1 .. Pos + 3);
      end;
   end Generar_Nombre_Aleatorio;

   -- Procedimiento que imprime y guarda el mensaje
   procedure Imprimir_Y_Guardar (Mensaje : in String) is
      Nombre_Archivo : constant String := Generar_Nombre_Aleatorio;
      Archivo : File_Type;
   begin
      -- Imprimir el mensaje en pantalla
      Put_Line ("Mensaje: " & Mensaje);
      Put_Line ("Guardando en archivo: " & Nombre_Archivo);
      
      -- Crear y escribir en el archivo
      Create (Archivo, Out_File, Nombre_Archivo);
      Put_Line (Archivo, Mensaje);
      Close (Archivo);
      
      Put_Line ("¡Archivo creado exitosamente!");
   end Imprimir_Y_Guardar;

begin
   Imprimir_Y_Guardar ("Hola, este es un mensaje de prueba desde Ada.");
end Imprimir_Mensaje;
