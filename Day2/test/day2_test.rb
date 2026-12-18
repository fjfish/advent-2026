# frozen_string_literal: true

require_relative "test_helper"
require "day2"

class Day2Test < Minitest::Test
  DATA_DIR = File.expand_path("../data", __dir__)

  def test_loads_the_puzzle_input
    day = Day2.load(File.join(DATA_DIR, "data.txt"))
    refute_empty day.route
  end

  def examples = { "roygbv" => 11, "vbgyor" => 30, "vvvvvv" => 35, "obbvb" => 16 }

  def test_examples
    examples.each do |route, distance|
      day = Day2.new(route)
      assert_equal distance, day.distance, "Distance of #{route} is not #{distance}"
    end
  end

  def test_transform
    day = Day2.new("ybryb")
    assert_equal "rrbbyy", day.max_route
  end

  def test_transform_distance
    { "groovyyoyo" => 55, "roygbvroygbvroygbv" => 103}.each do |route, distance|
      day = Day2.new(route)
      assert_equal distance, day.longest_route, "Longest distance of #{route} is not #{distance}"
    end
  end
end
