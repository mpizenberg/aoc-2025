app [main!] { pf: platform "https://github.com/lukewilliamboswell/roc-platform-template-zig/releases/download/0.1-test/7iDKk44no3gF9Nrh2VyF8Y5yvy1jUBhrbhHURN1WQptB.tar.zst" }

import pf.Stdout
import pf.Stderr

demo_input =
    \\L68
    \\L30
    \\R48
    \\L5
    \\R60
    \\L55
    \\L1
    \\L99
    \\R14
    \\L82

day_input = demo_input # TODO: copy actual input here


print! : Str => {}
print! = |msg| msg.split_on("\n").for_each!(Stdout.line!)


part1! : Str => Try(I64, _)
part1! = |input| {
    var $pos = 50
    var $zero_count = 0
    for line in input.split_on("\n") {
        motion = I64.from_str(line.drop_prefix("L").drop_prefix("R"))?
        if line.starts_with("L") {
            $pos = ($pos - motion).mod_by(100)
        } else if line.starts_with("R") {
            $pos = ($pos + motion).mod_by(100)
        } else {
            Stderr.line!("Invalid instruction: ${line}")
        }
        if $pos == 0 {
            $zero_count = $zero_count + 1
        }
    }
    Ok($zero_count)
}


part2! : Str => Try(I64, _)
part2! = |input| {

    var $pos = 50
    var $zero_count = 0

    for line in input.split_on("\n") {
        motion = I64.from_str(line.drop_prefix("L").drop_prefix("R"))?
        new_pos = if line.starts_with("L") { $pos - motion } else { $pos + motion }
        old_pos = $pos

        $pos = new_pos.mod_by(100)
        turns = (new_pos - $pos) / 100
        # print!("old_pos: ${old_pos.to_str()}, new_pos: ${new_pos.to_str()}, pos: ${$pos.to_str()}, turns: ${turns.to_str()}")

        $zero_count = $zero_count + turns.abs()
        if new_pos <= 0 {
            # Adjustments depending on starting and ending positions
            if old_pos == 0 {
                $zero_count = $zero_count - 1
            }
            if $pos == 0 {
                $zero_count = $zero_count + 1
            }
        }
    }
    Ok($zero_count)
}


run! = || {
    print!("Part 1 (demo): ${part1!(demo_input.trim())?.to_str()}")
    print!("Part 1: ${part1!(day_input.trim())?.to_str()}")
    print!("Part 2 (demo): ${part2!(demo_input.trim())?.to_str()}")
    print!("Part 2: ${part2!(day_input.trim())?.to_str()}")
    Ok({})
}


main! = |_args| {
    match run!() {
        Ok(_) => Ok({})
        Err(_) => Err(1)
    }
}
