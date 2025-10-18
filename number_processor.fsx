open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    (sum, average, max, min, squared)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, average, max, min, squared) = processNumbers numbers

// Format the results
let results = sprintf "Original numbers: %A\nSum: %d\nAverage: %.2f\nMax: %d\nMin: %d\nSquared: %A" 
                    numbers sum average max min squared

// Generate a random file name
let random = Random()
let randomFileName = sprintf "results_%d.txt" (random.Next(1000, 9999))

// Save the results to the file
File.WriteAllText(randomFileName, results)

printfn "Results saved to %s" randomFileName
printfn "%s" results