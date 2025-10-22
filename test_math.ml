(* Test file for the MathUtils module *)

open Math_utils

let () =
  Printf.printf "Testing MathUtils module:\n";
  
  (* Test basic arithmetic *)
  Printf.printf "Addition: 5.0 + 3.0 = %f\n" (MathUtils.add 5.0 3.0);
  Printf.printf "Subtraction: 5.0 - 3.0 = %f\n" (MathUtils.subtract 5.0 3.0);
  Printf.printf "Multiplication: 5.0 * 3.0 = %f\n" (MathUtils.multiply 5.0 3.0);
  Printf.printf "Division: 10.0 / 2.0 = %f\n" (MathUtils.divide 10.0 2.0);
  
  (* Test power and roots *)
  Printf.printf "Power: 2.0^3 = %f\n" (MathUtils.power 2.0 3.0);
  Printf.printf "Square: 5.0^2 = %f\n" (MathUtils.square 5.0);
  Printf.printf "Cube: 3.0^3 = %f\n" (MathUtils.cube 3.0);
  Printf.printf "Square root of 16 = %f\n" (MathUtils.sqrt 16.0);
  
  (* Test trigonometric functions *)
  Printf.printf "Sin of pi/2 = %f\n" (MathUtils.sin (MathUtils.pi /. 2.0));
  Printf.printf "Cos of 0 = %f\n" (MathUtils.cos 0.0);
  Printf.printf "Tan of pi/4 = %f\n" (MathUtils.tan (MathUtils.pi /. 4.0));
  
  (* Test constants *)
  Printf.printf "Pi = %f\n" MathUtils.pi;
  Printf.printf "E = %f\n" MathUtils.e;
  
  (* Test other functions *)
  Printf.printf "Natural log of e = %f\n" (MathUtils.log MathUtils.e);
  Printf.printf "Log base 10 of 100 = %f\n" (MathUtils.log10 100.0);
  Printf.printf "Absolute value of -5.5 = %f\n" (MathUtils.abs (-5.5));
  Printf.printf "Sign of -3.2 = %f\n" (MathUtils.sign (-3.2));
  Printf.printf "Max of 5.0 and 3.0 = %f\n" (MathUtils.max 5.0 3.0);
  Printf.printf "Min of 5.0 and 3.0 = %f\n" (MathUtils.min 5.0 3.0);
  
  (* Test integer functions *)
  Printf.printf "Factorial of 5 = %d\n" (MathUtils.factorial 5);
  Printf.printf "GCD of 12 and 8 = %d\n" (MathUtils.gcd 12 8);
  Printf.printf "LCM of 12 and 8 = %d\n" (MathUtils.lcm 12 8);
  
  (* Test angle conversions *)
  Printf.printf "90 degrees in radians = %f\n" (MathUtils.deg_to_rad 90.0);
  Printf.printf "pi/2 radians in degrees = %f\n" (MathUtils.rad_to_deg (MathUtils.pi /. 2.0));
  
  Printf.printf "All tests completed!\n"