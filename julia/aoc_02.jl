#!/usr/bin/env -S julia --project
module AdventOfCodeDayXX
    function parse_part1(filename::String)
        s = readline(filename)
        return [parse.(Int, split(r, "-")) for r in split(s, ",")]
    end

    function part1(filename::String)
        ranges = parse_part1(filename)
        invalids = collect(x for (a,b) in ranges for x in a:b if is_invalid(x))
        # @show invalids
        return sum(invalids)
    end

    function is_invalid(x)
        x_str = string(x)
        mid = length(x_str) ÷ 2
        left = x_str[1:mid]
        right = x_str[mid+1:end]
        left == right
    end

    function parse_part2(filename::String)
        parse_part1(filename)
    end

    function part2(filename::String)
        ranges = parse_part2(filename)
        invalids = collect(x for (a,b) in ranges for x in a:b if has_repeating_pattern(x))
        # @show invalids
        return sum(invalids)
    end

    function has_repeating_pattern(x)
        # Remark that it would be more efficient to only check
        # the prime factors instead, but it should be fast enough
        s = string(x)
        n = length(s)
        for d in 1:div(n,2)
            if n % d == 0
                block = s[1:d]
                if block^(n ÷ d) == s
                    return true
                end
            end
        end
        return false
    end

    function main()
        @show part1("../inputs/02-demo.txt")
        @show part1("../inputs/02.txt")
        @show part2("../inputs/02-demo.txt")
        @show part2("../inputs/02.txt")
    end

    function __init__()
        if abspath(PROGRAM_FILE) == @__FILE__
            main()
        end
    end
end
