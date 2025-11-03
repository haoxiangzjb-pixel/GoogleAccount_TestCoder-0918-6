// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移示例
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2 = {}", s2);

    // 2. 函数所有权转移示例
    println!("\n=== 函数所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移

    let x = 5;
    make_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still available: {}", x);  // 这行可以正常执行

    // 3. 返回值所有权转移示例
    println!("\n=== 返回值所有权转移 ===");
    let s4 = String::from("hello");
    let s5 = calculate_length(s4);  // s4的所有权转移到函数并返回给s5
    println!("s5 = {}", s5);

    // 4. 借用示例
    println!("\n=== 借用示例 ===");
    let s6 = String::from("hello");
    let len = get_length(&s6);  // 借用s6，不转移所有权
    println!("The length of '{}' is {}.", s6, len);  // s6仍然可用

    // 5. 可变借用示例
    println!("\n=== 可变借用示例 ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7);  // 可变借用
    println!("After change: {}", s7);

    // 6. 借用规则演示
    println!("\n=== 借用规则演示 ===");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8;  // 可变借用
        println!("Inside scope: {}", r1);
    }  // r1离开作用域，借用结束
    
    let r2 = &s8;  // 现在可以创建不可变借用
    println!("r2: {}", r2);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数复制值（适用于Copy类型）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以原值不受影响
}

// 函数接收所有权并返回所有权
fn calculate_length(s: String) -> String {
    println!("Length of '{}' is {}", s, s.len());
    s  // 返回String，所有权转移回调用者
}

// 函数借用（不获取所有权）
fn get_length(s: &String) -> usize {
    s.len()  // 返回长度，但不获取所有权
}

// 函数可变借用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // 修改借用的字符串
}