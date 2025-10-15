// F# program to process a list of numbers and save to a file with a random name

open System
open System.IO

// Function to process the list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    (sum, average, max, min, squared)

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [|1..10|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" randomString extension

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let sum, average, max, min, squared = processNumbers numbers

// Display results
printfn "Original numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Max: %d" max
printfn "Min: %d" min
printfn "Squared: %A" squared

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Create content to save
let content = 
    sprintf """Original numbers: %A
Sum: %d
Average: %.2f
Max: %d
Min: %d
Squared: %A""" numbers sum average max min squared

// Write to the file
File.WriteAllText(fileName, content)

printfn "Results saved to file: %s" fileName