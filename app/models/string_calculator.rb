class StringCalculator
  @@add_invoked_count = 0

  def self.add(numbers_string)
    @@add_invoked_count += 1
    return 0 if numbers_string.blank?
    custom_delimiter = nil
    if numbers_string.start_with?("//")
      custom_delimiter = numbers_string.split("//")[1].split("\n")[0]
      custom_delimiter.delete_prefix!("[")
      custom_delimiter.delete_suffix!("]")
      custom_delimiter = custom_delimiter.split("][")
      numbers_string = numbers_string.split("\n")[1]
    end
    delimiters = [",", "\n"]
    if custom_delimiter
      delimiters << custom_delimiter
    end
    delimiters.flatten!
    numbers = numbers_string.split(Regexp.union(delimiters)).map(&:to_i)
    negative_numbers = numbers.select { |number| number < 0 }
    raise "Negatives not allowed: #{negative_numbers.join(",")}" if negative_numbers.any?
    numbers = numbers.select { |number| number <= 1000 }
    numbers.sum
  end

  def self.get_add_invoked_count
    @@add_invoked_count ||= 0
  end

  def self.reset_add_invoked_count
    @@add_invoked_count = 0
  end
end