// Rust Ownership Demo
// This program demonstrates the key concepts of ownership in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Functions and ownership
    println!("\n=== Functions and Ownership ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let s4 = String::from("hello again");
    let s5 = calculate_length(s4); // s4 is moved to calculate_length, but s5 gets returned
    println!("String: {}, Length: {}", s5, calculate_length_ref(&s5)); // Using reference to avoid taking ownership

    // 3. References and borrowing
    println!("\n=== References and Borrowing ===");
    let mut s6 = String::from("hello");
    change(&mut s6); // Mutable reference
    println!("Changed string: {}", s6);

    // 4. Multiple immutable references OR one mutable reference (but not both)
    println!("\n=== Borrowing Rules ===");
    let s7 = String::from("hello");
    let r1 = &s7; // immutable reference
    let r2 = &s7; // immutable reference
    println!("r1: {}, r2: {}", r1, r2); // This is fine - multiple immutable references

    let r3 = &mut s7.clone(); // mutable reference
    println!("r3: {}", r3); // This is fine - single mutable reference

    // 5. Dangling references prevention
    println!("\n=== Preventing Dangling References ===");
    let s8 = no_dangle(); // This works because we're returning the owned value
    println!("Returned string: {}", s8);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Took ownership of: {}", some_string);
} // some_string goes out of scope and is dropped

// Function that takes ownership and returns it
fn calculate_length(s: String) -> String {
    println!("Length of '{}' is {} characters", s, s.len());
    s // Return ownership back to caller
}

// Function that uses a reference to avoid taking ownership
fn calculate_length_ref(s: &String) -> usize {
    s.len() // We can read s but don't own it
} // s goes out of scope but nothing happens since we don't own the value

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
} // The reference goes out of scope, but the original value is still owned by the caller

// Function that returns an owned value (prevents dangling reference)
fn no_dangle() -> String {
    let s = String::from("hello");
    s // Return the owned value, not a reference
}