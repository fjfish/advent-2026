# frozen_string_literal: true

class Day1
  def self.load(path)
    new(File.readlines(path, chomp: true).map(&:to_i))
  end

  attr_reader :numbers

  def initialize(numbers)
    @numbers = numbers
  end

  def three_most_frequent_numbers
    numbers.tally.sort_by(&:last).reverse.take(3).map(&:first)
  end

  def multiply_three_most_frequent_numbers
    three_most_frequent_numbers.reduce(&:*)
  end

  def three_least_common_numbers
    numbers.tally.sort_by(&:first).take(3).map(&:first)
  end

  def multiply_three_least_common_numbers
    three_least_common_numbers.reduce(&:*)
  end

end

if __FILE__ == $PROGRAM_NAME
  path = ARGV[0] || File.expand_path("../data/data.txt", __dir__)
  day = Day1.load(path)
  puts day.three_most_frequent_numbers
  puts day.multiply_three_most_frequent_numbers
  puts day.three_least_common_numbers
  puts day.multiply_three_least_common_numbers
end