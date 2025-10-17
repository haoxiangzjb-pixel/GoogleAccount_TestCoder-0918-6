fn main() {
    // 演示所有权概念
    println!("=== Rust 所有权演示 ===");

    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数中的所有权
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内
    // println!("{}", s3); // 这行会报错

    let x = 5;
    make_copy(x); // x是Copy类型，值被复制而不是移动
    println!("x is still available: {}", x); // 这行可以正常执行

    // 3. 返回值的所有权
    let s4 = gives_ownership(); // 函数返回值的所有权被转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // 传入值的所有权转移，函数返回值的所有权再转移回来
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("After change: {}", s8);
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数接收Copy类型的值
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以只是被复制，没有被移动
}

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权被转移给调用者
}

// 函数接收String的所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权给调用者
}

// 函数接收对String的引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问值，不获取所有权
} // s离开作用域，但不释放引用的值

// 函数修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}