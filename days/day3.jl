#! /usr/bin/env julia

using DSP

test_input = """
#######
#######
#######
#######
#######
#######
#######
"""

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

function corner_matrix(n)::Matrix{UInt8}
    corner_one = m::Matrix{UInt8} -> begin
        m[1, 1] = 1
        m[1, end] = 1
        m[end, 1] = 1
        m[end, end] = 1
        m
    end
    zeros(UInt8, n, n) |> corner_one
end

function corner_matricies_range(n)::Vector{Matrix{UInt8}}
    map(corner_matrix, 2:n)
end

function day1(input::Matrix{UInt8})
    n = size(input, 1)
    mapreduce(+, corner_matricies_range(n)) do cm
        result = conv(cm, input)
        count(result .== 4)
    end
end

function rotated_corner_matricies(n)::Vector{Matrix{UInt8}}
    tops = map(x -> (1, x), 1:n-1)
    bottoms = map(x -> (n, n-x+1), 1:n-1)
    rights = map(x -> (x, n), 1:n-1)
    lefts = map(x -> (n-x+1, 1), 1:n-1)

    map(zip(tops, rights, bottoms, lefts)) do idxs
        m = zeros(UInt8, n, n)
        map(s -> setindex!(m, 1, s[1], s[2]), idxs)
        m
    end
end

function rotated_corner_matricies_range(n)::Vector{Matrix{UInt8}}
    map(rotated_corner_matricies, 2:n) |> s -> reduce(vcat, s)
end

# very slow
function day2(input::Matrix{UInt8})
    n = size(input, 1)
    mapreduce(+, rotated_corner_matricies_range(n)) do cm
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
input |> day2 |> println
