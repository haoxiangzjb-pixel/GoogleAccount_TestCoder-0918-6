// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已被转移
    println!("s2 = {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已被转移
    
    let x = 5;
    make_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x = {} (依然可以使用)", x);  // x仍然有效

    // 3. 函数返回值的所有权
    println!("\n=== 函数返回值的所有权 ===");
    let s4 = give_ownership();  // 函数返回值的所有权转移给s4
    println!("s4 = {}", s4);
    
    let s5 = String::from("rust");
    let s6 = take_and_give_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s6 = {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("字符串 '{}' 的长度是 {}，s7依然有效", s7, len);

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("修改前: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("修改后: {}", s8);

    // 6. 垂直作用域中的所有权
    println!("\n=== 垂直作用域中的所有权 ===");
    let s9;  // 声明但未初始化
    {
        let s10 = String::from("inner scope");
        s9 = s10;  // 将s10的所有权转移给s9
    }  // s10离开作用域，但其值的所有权已转移，所以不会被清理
    println!("s9 = {}", s9);  // s9仍然有效
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("接收的字符串: {}", some_string);
    // some_string在这里离开作用域并被丢弃
}

// 函数处理Copy类型（不会转移所有权）
fn make_copy(some_integer: i32) {
    println!("接收的整数: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以不会发生任何特殊操作
}

// 函数返回值的所有权
fn give_ownership() -> String {
    let some_string = String::from("from function");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接受并返回所有权
fn take_and_give_back(a_string: String) -> String {
    a_string  // 接收所有权，然后返回给调用者
}

// 使用引用（借用）而不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有值的所有权，所以不会在离开作用域时被清理
}

// 使用可变引用修改值
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}