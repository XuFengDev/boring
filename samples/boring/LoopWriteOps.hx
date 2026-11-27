package boring;

class LoopWriteOps {
    /**
        A counted fill whose range starts at `start`: the array holds `i * 10`
        for each `i` in `start...end`. The result packs the element sum and the
        element count as `sum * 100 + count`, so a fill that starts at 0 instead
        of `start` changes both parts. (CountedFillNonZeroStart)
    **/
    public static function fillFromStart(start:Int, end:Int):Int {
        final values = new Array<Int>();
        for (i in start...end)
            values.push(i * 10);
        var sum = 0;
        for (i in 0...values.length)
            sum += values[i];
        return sum * 100 + values.length;
    }

    public static function tailIncrement(n:Int):Int {
        var total = 0;
        var i = 1;
        var bound = n;
        while (i < bound) {
            total += i;
            i += 1;
        }
        return total;
    }

    public static function branchIncrement(n:Int):Int {
        var total = 0;
        var i = 1;
        var bound = n;
        while (i < bound) {
            total += i;
            if (i == 2)
                i++;
            i += 1;
        }
        return total;
    }

    public static function nonUnitIncrement(n:Int):Int {
        var total = 0;
        var i = 1;
        var bound = n;
        while (i < bound) {
            total += i;
            i += 2;
        }
        return total;
    }

    public static function closureIncrement(n:Int):Int {
        var total = 0;
        var i = 1;
        var bound = n;
        #if rust_output
        // Rust closures capture by immutable reference; the in-body write
        // below keeps the same iteration behavior without a captured write.
        while (i < bound) {
            total += i;
            i += 2;
        }
        #else
        var advance = function() {
            i++;
        };
        while (i < bound) {
            total += i;
            advance();
            i += 1;
        }
        #end
        return total;
    }
}
