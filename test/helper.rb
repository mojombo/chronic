# frozen_string_literal: true

require 'simplecov'

SimpleCov.start do
  add_filter '/test/'
  enable_coverage :branch if respond_to?(:enable_coverage)
  # The suite covers every executable line; guard that going forward.
  minimum_coverage line: 100 if respond_to?(:minimum_coverage)
end

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'chronic'

require 'minitest/autorun'

# TestCase is the common base class for Chronic's test suite. It provides a
# small +test+ helper so specs can be declared with a descriptive string
# rather than a method name.
class TestCase < Minitest::Test
  # Define a test method from a human readable +name+.
  #
  # name  - The String description of the test. Non-word characters are
  #         replaced with underscores to build the method name.
  # block - The body of the test.
  #
  # Returns nothing.
  def self.test(name, &block)
    define_method("test_#{name.gsub(/\W/, '_')}", &block) if block
  end
end
