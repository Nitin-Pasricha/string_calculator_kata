class StringCalculator
  def self.add(numbers_string)
    return 0 if numbers_string.blank?
    numbers = numbers_string.split(",").map(&:to_i)
    numbers.sum
  end
end