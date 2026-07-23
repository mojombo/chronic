# frozen_string_literal: true

module Chronic
  # A lightweight month/day pair (no year) used to describe recurring points
  # in the calendar such as the boundaries of the seasons. It knows how to
  # tell whether it falls between two other MiniDates, including ranges that
  # wrap around the end of the year.
  class MiniDate
    attr_accessor :month, :day

    # Build a MiniDate from any object that responds to #month and #day
    # (for example a Time or Date).
    def self.from_time(time)
      new(time.month, time.day)
    end

    def initialize(month, day)
      raise ArgumentError, '1..12 are valid months' unless (1..12).include?(month)

      @month = month
      @day = day
    end

    # Returns true when this MiniDate falls within the inclusive range
    # md_start..md_end. The range may wrap the end of the year (for example
    # winter runs from December to March).
    def is_between?(md_start, md_end)
      return false if @month == md_start.month && @month == md_end.month &&
                      (@day < md_start.day || @day > md_end.day)
      return true if (@month == md_start.month && @day >= md_start.day) ||
                     (@month == md_end.month && @day <= md_end.day)

      i = (md_start.month % 12) + 1

      until i == md_end.month
        return true if @month == i

        i = (i % 12) + 1
      end

      false
    end

    # Returns true when +other+ has the same month and day.
    def equals?(other)
      @month == other.month and @day == other.day
    end
  end
end
