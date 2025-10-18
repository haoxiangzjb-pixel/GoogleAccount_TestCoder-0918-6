// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // Ownership is moved from s1 to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("s1 is no longer valid after the move\n");

    // Example 2: Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    
    let x = 5; // Integer types implement Copy trait
    makes_copy(x); // x is copied, not moved
    println!("x is still valid after function call: {}", x);
    println!();

    // Example 3: Functions that return values and transfer ownership
    println!("3. Functions that return values:");
    let s4 = gives_ownership(); // Function returns ownership
    println!("s4 received ownership: {}", s4);
    
    let s5 = String::from("test");
    println!("Before function, s5 = {}", s5);
    let s6 = takes_and_gives_back(s5); // Transfer ownership to function and back
    println!("After function, s6 = {}", s6);
    println!();

    // Example 4: References and borrowing
    println!("4. References and borrowing:");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // Borrow s7 without taking ownership
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    println!();

    // Example 5: Mutable references
    println!("5. Mutable references:");
    let mut s8 = String::from("hello");
    println!("Before modification: {}", s8);
    change(&mut s8); // Borrow mutably
    println!("After modification: {}", s8);
    println!();

    // Example 6: Preventing multiple mutable references
    println!("6. Preventing multiple mutable references:");
    let mut s9 = String::from("hello");
    
    {
        let r1 = &mut s9;
        println!("First mutable reference: {}", r1);
    } // r1 goes out of scope
    
    let r2 = &mut s9;
    println!("Second mutable reference: {}", r2);
    println!();

    // Example 7: Dangling references prevention
    println!("7. Dangling references prevention:");
    let reference_to_nothing = dangle();
    println!("Returned string: {}", reference_to_nothing);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Owned string in function: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not move) of an integer
fn makes_copy(some_integer: i32) {
    println!("Integer in function: {}", some_integer);
    // some_integer goes out of scope, but nothing happens since integers implement Copy
}

// Function that returns ownership
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Return ownership to the calling function
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the calling function
}

// Function that takes a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so no ownership is transferred
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// Function that demonstrates returning an owned value instead of a dangling reference
fn dangle() -> String {
    let s = String::from("hello");
    s // Return the owned value, not a reference
}