module Fibonacci
  def self.fib(times)
    sequence = []
    for i in (0..times)
      sequence[i] = if sequence.length == 0
                      0
                    elsif sequence.length == 1
                      1
                    else
                      sequence[i - 1] + sequence[i - 2]
                    end
    end

    sequence
  end

  def self.fib_rec(times)
    return [0] if times == 0

    return [0, 1] if times == 1

    result = fib_rec(times - 1)
    result << result[-1] + result[-2]

    result
  end
end

p Fibonacci.fib(10)
p Fibonacci.fib_rec(10)
