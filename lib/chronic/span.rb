# frozen_string_literal: true

module Chronic
  # A Span represents a range of time. Since this class extends
  # Range, you can use #begin and #end to get the beginning and
  # ending times of the span (they will be of class Time)
  class Span < Range
    # Returns the width of this span in seconds
    def width
      (self.end - self.begin).to_i
    end

    # Add a number of seconds to this span, returning the
    # resulting Span
    def +(other)
      Span.new(self.begin + other, self.end + other)
    end

    # Subtract a number of seconds to this span, returning the
    # resulting Span
    def -(other)
      self + -other
    end

    # Prints this span in a nice fashion
    def to_s
      "(#{self.begin}..#{self.end})"
    end
  end
end
