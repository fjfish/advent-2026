# frozen_string_literal: true

require "rake/testtask"

# Runs the tests of every day: rake test
# One day only:                rake test DAY=Day1-1
Rake::TestTask.new(:test) do |t|
  day = ENV.fetch("DAY", "*")
  t.libs << "#{day}/src"
  t.test_files = FileList["#{day}/test/**/*_test.rb"]
  t.warning = true
end

task default: :test
