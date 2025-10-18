package main

import (
	"fmt"
	"sync"
	"time"
)

func printNumbers(wg *sync.WaitGroup) {
	defer wg.Done() // 完成时通知WaitGroup
	
	for i := 1; i <= 10; i++ {
		fmt.Printf("Goroutine: %d\n", i)
		time.Sleep(100 * time.Millisecond) // 短暂延迟以便观察输出
	}
}

func main() {
	var wg sync.WaitGroup
	
	// 启动协程来打印数字
	wg.Add(1)
	go printNumbers(&wg)
	
	// 等待协程完成
	wg.Wait()
	fmt.Println("All numbers printed!")
}