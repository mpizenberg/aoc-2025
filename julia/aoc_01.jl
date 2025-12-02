#!/usr/bin/env -S julia --project
module AdventOfCodeDayXX
    function parse_part1(filename::String)
        return readlines(filename)
    end

    function part1(filename::String)
        lines = parse_part1(filename)
        pos = 50
        zero_count = 0
        for line in lines
            sign = line[1]
            count = parse(Int, line[2:end])
            if sign == 'L'
                pos = mod(pos - count, 100)
            elseif sign == 'R'
                pos = mod(pos + count, 100)
            else
                error("Unknown line: $line")
            end
            if pos == 0
                zero_count += 1
            end
        end
        return zero_count
    end

    function parse_part2(filename::String)
        parse_part1(filename)
    end

    function part2(filename::String)
        lines = parse_part2(filename)

        pos = 50
        old_pos = pos
        new_pos = pos

        zero_count = 0
        for line in lines
            sign = line[1]
            count = parse(Int, line[2:end])
            if sign == 'L'
                new_pos = (pos - count)
            elseif sign == 'R'
                new_pos = (pos + count)
            else
                error("Unknown line: $line")
            end
            old_pos = pos
            turns, pos = fldmod(new_pos, 100)
            zero_count += abs(turns)
            if new_pos <= 0
                # Adjustements depending on starting and ending position
                if old_pos == 0
                    zero_count -= 1
                end
                if pos == 0
                    zero_count += 1
                end
            end
        end
        return zero_count
    end

    function main()
        @show part1("../inputs/01-demo.txt")
        @show part1("../inputs/01.txt")
        @show part2("../inputs/01-demo.txt")
        @show part2("../inputs/01.txt")
    end

    function __init__()
        if abspath(PROGRAM_FILE) == @__FILE__
            main()
        end
    end
end
