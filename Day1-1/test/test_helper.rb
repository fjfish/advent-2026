# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../src", __dir__)

require "minitest/autorun"
require "minitest/reporters"

Minitest::Reporters.use! Minitest::Reporters::DefaultReporter.new(color: true)

DATA_DIR = File.expand_path("../data", __dir__)
