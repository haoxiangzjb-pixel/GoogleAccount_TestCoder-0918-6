// Rust Ownership Demonstration

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    
    // println!("{}, world!", s1); // This would cause a compile-time error
    println!("{}, world!", s2); // This works fine
    
    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("hello");
    takes_ownership(s3); // s3's ownership is moved to the function
    
    // println!("{}", s3); // This would cause a compile-time error
    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer
    println!("x is still accessible: {}", x); // This works fine
    
    // Example 3: Functions returning values
    println!("\n=== Example 3: Functions Returning Values ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    let s5 = String::from("world");
    let s6 = takes_and_gives_back(s5); // Takes ownership of s5, returns it to s6
    println!("s4: {}, s6: {}", s4, s6);
    
    // Example 4: Borrowing
    println!("\n=== Example 4: Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // Borrow s7 without taking ownership
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // Mutable borrow
    println!("After change: {}", s8);
    
    // Example 6: Multiple immutable or single mutable borrows
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference is allowed (after immutable references go out of scope)
    let r3 = &mut s9;
    println!("r3: {}", r3);
}

fn takes_ownership(some_string: String) {
    println!("This function took ownership of: {}", some_string);
} // some_string goes out of scope and is dropped here

fn makes_copy(some_integer: i32) {
    println!("This function received a copy of: {}", some_integer);
} // some_integer goes out of scope, but since it's Copy, nothing special happens

fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // Ownership is given to the calling function
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // Ownership is taken and then returned
}

fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // Length is returned, but ownership of s is not taken
} // s goes out of scope, but since it doesn't have ownership of what it refers to, nothing happens

fn change(some_string: &mut String) {
    some_string.push_str(", world"); // Modify the string through the mutable reference
}