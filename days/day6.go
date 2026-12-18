package main

import (
	"fmt"
	"os"
	"strings"
)

const testInput = `paste the example here`

func part1(lines []string) int {
	return 0
}

func part2(lines []string) int {
	return 0
}

func main() {
	var raw string
	if len(os.Args) > 1 && os.Args[1] == "test" {
		raw = testInput
	} else {
		b, err := os.ReadFile("inputs/day6.txt")
		if err != nil {
			panic(err)
		}
		raw = string(b)
	}
	lines := strings.Split(strings.TrimSpace(raw), "\n")

	fmt.Println("part 1:", part1(lines))
	fmt.Println("part 2:", part2(lines))
}
