# frozen_string_literal: true

require_relative "test_helper"
require "day1"
require 'debug'

class Day1Test < Minitest::Test

  DATA_DIR = File.expand_path("../data", __dir__)

  def test_loads_the_puzzle_input
    day = Day1.load(File.join(DATA_DIR, "data.txt"))

    assert_equal 100, day.numbers.first
    refute_empty day.numbers
  end

  def test_loads_the_puzzle_input_example
    day = Day1.load(File.join(DATA_DIR, "data.txt"))
    assert_equal 100, day.numbers.first
  end

  def example_data = [4,4,4,5,5,6,6,6,7,9,10]

  def test_three_most_frequent_numbers
    day = Day1.new(example_data)
    assert_equal [6, 4, 5], day.three_most_frequent_numbers
  end

  def test_three_least_common_numbers
    day = Day1.new(example_data)
    assert_equal [7,9,10], day.three_least_common_numbers
  end

  def test_multiply_three_most_frequent_numbers
    day = Day1.new(example_data)
    assert_equal 120, day.multiply_three_most_frequent_numbers
  end

  def test_multiply_three_least_common_numbers
    day = Day1.new(example_data)
    assert_equal [7,9,10].reduce(:*), day.multiply_three_least_common_numbers
  end

end
