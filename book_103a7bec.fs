// F#记录类型定义图书信息
type Book = {
    Id: int
    Title: string
    Author: string
    ISBN: string
    PublishYear: int
    Price: decimal
    Genre: string
}

// 示例：创建一个图书实例
let sampleBook = {
    Id = 1
    Title = "F# Programming Guide"
    Author = "Microsoft Press"
    ISBN = "978-1234567890"
    PublishYear = 2023
    Price = 49.99m
    Genre = "Programming"
}

// 打印图书信息的函数
let printBook (book: Book) =
    printfn "ID: %d" book.Id
    printfn "Title: %s" book.Title
    printfn "Author: %s" book.Author
    printfn "ISBN: %s" book.ISBN
    printfn "Publish Year: %d" book.PublishYear
    printfn "Price: %.2f" book.Price
    printfn "Genre: %s" book.Genre

// 示例用法
printBook sampleBook