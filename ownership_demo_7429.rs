// Rust Ownership Demo
// This program demonstrates the core concepts of ownership in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile error:
    // println!("{}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2); // This works fine
    
    // 2. Ownership and functions
    println!("\n=== Ownership and Functions ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    
    // The following line would cause a compile error:
    // println!("{}", s3); // Error: value borrowed here after move
    
    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer
    println!("x is still available after function call: {}", x); // This works fine
    
    // 3. Return values and ownership
    println!("\n=== Return Values and Ownership ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets ownership
    
    println!("s4: {}", s4);
    println!("s6: {}", s6);
    
    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    
    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After change: {}", s8);
    
    // 6. Preventing multiple mutable references
    println!("\n=== Preventing Multiple Mutable References ===");
    let mut s9 = String::from("hello");
    
    {
        let r1 = &mut s9;
        println!("r1: {}", r1);
    } // r1 goes out of scope here, so we can create a new reference
    
    let r2 = &mut s9;
    println!("r2: {}", r2);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not move) of an integer
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Move some_string to the caller
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the caller
}

// Function that takes a reference to a String (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't own the value, nothing happens

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}