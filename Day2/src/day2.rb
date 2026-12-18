# frozen_string_literal: true

require 'debug'

class Day2
  def self.load(path)
    new(File.read(path, chomp: true))
  end

  attr_reader :route, :max_route

  def initialize(route)
    # Always start with r - which bites
    @route = "r" + route
    transform_to_longest_route

  end

  def distance
    calculate_distance(route)
  end

  def longest_route
    calculate_distance(max_route)
  end

  private

  def calculate_distance(route)
    route.chars.each_cons(2).sum { |f, t| pair_distance(f, t) }
  end

  VALUES = %w[r o y g b v].freeze

  def transform_to_longest_route
    @max_route = String.new
    # Get counts of each char
    tally = route.chars.tally

    next_letter = first_letter = route.chars.first

    begin
      max_route << next_letter * tally[next_letter]
      distances = descending_distances_from(next_letter)
      next_letter = distances.find { |dist| tally[dist.first] }
      next_letter = next_letter.first if next_letter
    end until next_letter == first_letter || next_letter.nil?
  end

  def descending_distances_from(letter)
    # Find the index of the starting letter
    start_index = VALUES.index(letter)
    return [] unless start_index # Return empty if the letter is not found

    # Compute circular distances to all other letters
    distances = []
    VALUES.each_with_index.map do |value, i|
      next [value, 0] if i == start_index # Ignore gg (self-distance of 0)

      # Calculate forward and backward distances
      dist = pair_distance(letter, value)

      distances[i] = [value, dist]
    end

    # Sort distances in descending order and remove zeros
    distances.compact.reject { |thing| thing.last == 0 }.sort_by(&:last).reverse
  end

  def pair_distance(f, t)

    return 6 if f == t
    index_f = VALUES.index(f)
    index_t = VALUES.index(t)

    # Calculate distance with modulo applied to wrap around the circle
    (index_t - index_f) % VALUES.size
  end
end

if __FILE__ == $PROGRAM_NAME
  path = ARGV[0] || File.expand_path("../data/data.txt", __dir__)
  day = Day2.load(path)
  puts day.distance
  puts day.longest_route
end