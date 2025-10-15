// Rust Ownership Concept Demonstration

fn main() {
    println!("=== Rust Ownership Concept Demonstration ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After move: s1 is no longer valid\n");

    // Example 2: Function ownership transfer
    println!("2. Ownership transfer to function:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    println!("After function call, s3 is no longer valid\n");

    // Example 3: Function returning ownership
    println!("3. Function returning ownership:");
    let s4 = String::from("rust");
    println!("Before function call, s4 = {}", s4);
    
    let s5 = return_ownership(s4); // Ownership of s4 is moved to function, then returned to s5
    println!("After function call, s5 = {}", s5);
    println!("s4 is no longer valid\n");

    // Example 4: Borrowing (not taking ownership)
    println!("4. Borrowing (reference):");
    let s6 = String::from("borrowing");
    println!("s6 = {}", s6);
    
    let len = calculate_length(&s6); // &s6 creates a reference without transferring ownership
    println!("Length of s6 is: {}", len);
    println!("s6 is still valid: {}", s6);
    println!("After borrowing, s6 is still valid\n");

    // Example 5: Mutable borrowing
    println!("5. Mutable borrowing:");
    let mut s7 = String::from("hello");
    println!("Before mutation: s7 = {}", s7);
    
    change(&mut s7); // Pass a mutable reference
    println!("After mutation: s7 = {}", s7);
    println!();
    
    // Example 6: Demonstrating scope and drop
    println!("6. Scope and automatic cleanup:");
    {
        let s8 = String::from("scoped");
        println!("Inside scope: s8 = {}", s8);
    } // s8 goes out of scope here and is automatically dropped
    println!("s8 is no longer valid after scope ends\n");

    println!("=== End of Ownership Demonstration ===");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Inside take_ownership function: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that takes a String and returns it, transferring ownership back
fn return_ownership(some_string: String) -> String {
    println!("Inside return_ownership function: {}", some_string);
    // Return the string, transferring ownership back to caller
    some_string
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
}

// Function that mutably borrows a string to modify it
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Modify the original string through the mutable reference
}