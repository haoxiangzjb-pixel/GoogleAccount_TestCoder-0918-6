// Rust Ownership Demonstration
// This file demonstrates the core concepts of Rust's ownership system:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. There can only be one owner at a time

fn main() {
    println!("--- Rust Ownership Concepts ---");
    
    // Example 1: Basic ownership transfer
    println!("\n1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // Ownership is transferred from s1 to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("Ownership moved from s1 to s2. s1 is no longer valid.");
    
    // Example 2: Function ownership transfer
    println!("\n2. Function ownership transfer:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    take_ownership(s3); // Ownership of s3 is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    
    let x = 5; // Integer values are copied, not moved (Copy trait)
    println!("Before function call, x = {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call, x = {}", x); // This works fine!
    
    // Example 3: Returning ownership
    println!("\n3. Returning ownership:");
    let s4 = String::from("hello");
    println!("Original s4 = {}", s4);
    let s5 = take_and_return_ownership(s4); // Ownership moved to function and returned
    println!("After function call, s5 = {}", s5);
    // s4 is no longer valid here
    
    // Example 4: References and borrowing
    println!("\n4. References and borrowing:");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6); // Borrow s6 without taking ownership
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    
    // Example 5: Mutable references
    println!("\n5. Mutable references:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change(&mut s7); // Borrow s7 mutably
    println!("After mutation: {}", s7);
    
    // Example 6: Multiple immutable references OR one mutable reference
    println!("\n6. Reference borrowing rules:");
    let s8 = String::from("multiple");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {} (multiple immutable refs allowed)", r1, r2);
    
    // But we cannot have a mutable reference while immutable ones exist
    // let r3 = &mut s8; // This would cause a compile error
    
    // After immutable references go out of scope, we can create a mutable one
    {
        let r3 = &s8; // immutable reference
        println!("Inside scope, r3: {}", r3);
    } // r3 goes out of scope
    
    let r4 = &mut s8; // Now this is allowed
    r4.push_str(" mutable");
    println!("After mutable reference: {}", r4);
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return_ownership(a_string: String) -> String {
    println!("Received and will return: {}", a_string);
    a_string // Return ownership to the caller
}

// Function that borrows a reference (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that mutably borrows a reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Modify the string through the mutable reference
}