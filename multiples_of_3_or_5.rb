module MultiplesOf3Or5
  def self.find(number, sum = 0)
    if number == 0
      return sum
    end

    if number % 5 == 0 || number % 3 == 0
      sum += number
    end
    
    find(number - 1, sum)
  end
end

p MultiplesOf3Or5.find(1000)