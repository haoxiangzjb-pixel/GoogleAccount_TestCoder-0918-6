// F# program to process a list of numbers
open System

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to process the list - calculate sum, average, and square each number
let processNumbers nums =
    let sum = List.sum nums
    let avg = List.average (List.map float nums)
    let squared = List.map (fun x -> x * x) nums
    (sum, avg, squared)

// Process the numbers
let (sum, avg, squared) = processNumbers numbers

// Display results
printfn "Original numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Squared numbers: %A" squared

// Additional processing: filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
printfn "Even numbers: %A" evenNumbers

// Additional processing: find maximum and minimum
let maxNum = List.max numbers
let minNum = List.min numbers
printfn "Maximum: %d" maxNum
printfn "Minimum: %d" minNum