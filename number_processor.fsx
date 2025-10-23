// F# Program to process a list of numbers
open System

// Define a list of sample numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 11; 12; 13; 14; 15]

// Function to filter even numbers
let getEvenNumbers lst = 
    lst |> List.filter (fun x -> x % 2 = 0)

// Function to filter odd numbers
let getOddNumbers lst = 
    lst |> List.filter (fun x -> x % 2 <> 0)

// Function to square each number
let squareNumbers lst = 
    lst |> List.map (fun x -> x * x)

// Function to calculate sum of numbers
let sumNumbers lst = 
    lst |> List.sum

// Function to calculate average of numbers
let averageNumbers lst = 
    if List.isEmpty lst then 0.0
    else 
        let sum = lst |> List.sum
        float sum / float (List.length lst)

// Function to find maximum number
let maxNumber lst = 
    match lst with
    | [] -> None
    | _ -> Some (lst |> List.max)

// Function to find minimum number
let minNumber lst = 
    match lst with
    | [] -> None
    | _ -> Some (lst |> List.min)

// Display original list
printfn "Original list: %A" numbers

// Process the list and display results
printfn "Even numbers: %A" (getEvenNumbers numbers)
printfn "Odd numbers: %A" (getOddNumbers numbers)
printfn "Squared numbers: %A" (squareNumbers numbers)
printfn "Sum of numbers: %d" (sumNumbers numbers)
printfn "Average of numbers: %.2f" (averageNumbers numbers)
printfn "Maximum number: %A" (maxNumber numbers)
printfn "Minimum number: %A" (minNumber numbers)

// Create a result summary
let result = 
    sprintf """Number Processing Results:
Original list: %A
Even numbers: %A
Odd numbers: %A
Squared numbers: %A
Sum of numbers: %d
Average of numbers: %.2f
Maximum number: %s
Minimum number: %s""" numbers (getEvenNumbers numbers) (getOddNumbers numbers) (squareNumbers numbers) (sumNumbers numbers) (averageNumbers numbers) (match maxNumber numbers with | Some n -> string n | None -> "None") (match minNumber numbers with | Some n -> string n | None -> "None")

// Save results to a file with a random name
let random = System.Random()
let randomFileName = sprintf "/workspace/number_results_%d.txt" (random.Next(10000, 99999))
System.IO.File.WriteAllText(randomFileName, result)
printfn "\nResults saved to file: %s" randomFileName