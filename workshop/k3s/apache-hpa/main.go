package main

import (
	"fmt"
	"math"
)

func main() {
	x := 0.0001
	for i := 0; i <= 10_000_000; i++ {
		x += math.Sqrt(x)
	}
	fmt.Printf("Content-Type: text/plain\r\n\r\nOK! (%.0f)\n", x)
}
