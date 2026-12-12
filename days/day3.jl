#! /usr/bin/env julia

using DSP

test_input = """
#...#..
.......
..#...#
.......
#...#..
.......
..#...#"""

function string_input_to_matrix(s::String)::Matrix{UInt8}
    s |>
    split |>
    lines -> stack(lines, dims=1) |>
             mat -> UInt8.(mat .== '#')
end

function get_test_input()::Matrix{UInt8}
    test_input |> string_input_to_matrix
end

function get_input()::Matrix{UInt8}
    read("inputs/day3.txt", String) |> string_input_to_matrix
end

function corner_matricies(n)::Vector{Matrix{UInt8}}
    corner_one = m::Matrix{UInt8} -> begin
        m[1, 1] = 1
        m[1, end] = 1
        m[end, 1] = 1
        m[end, end] = 1
        m
    end
    map(
        s -> zeros(UInt8, s, s) |> corner_one,
        2:n
    )
end

function day1(input::Matrix{UInt8})
    n = size(input, 1)
    mapreduce(+, corner_matricies(n)) do cm
        result = conv(cm, input)
        count(result .== 4)
    end
end

input = if isempty(ARGS)
    get_input()
else
    get_test_input()
end

input |> day1 |> println
