# frozen_string_literal: true

module Chronic
  # Clock helpers and constants used while resolving times. All methods are
  # class methods; the class is never instantiated.
  class Time
    HOUR_SECONDS = 3600 # 60 * 60
    MINUTE_SECONDS = 60
    SECOND_SECONDS = 1 # haha, awesome
    SUBSECOND_SECONDS = 0.001

    # Checks if given number could be hour
    def self.could_be_hour?(hour, width = nil, hours12 = false)
      hour.between?(0, (hours12 ? 12 : 24)) && (width.nil? || width.positive?)
    end

    # Checks if given number could be minute
    def self.could_be_minute?(minute, width = nil)
      minute.between?(0, 60) && (width.nil? || width <= 2)
    end

    # Checks if given number could be second
    def self.could_be_second?(second, width = nil)
      second.between?(0, 60) && (width.nil? || width <= 2)
    end

    # Checks if given number could be subsecond
    def self.could_be_subsecond?(subsecond, width = nil)
      subsecond.between?(0, 999_999) && (width.nil? || width.positive?)
    end

    # normalize offset in seconds to offset as string +mm:ss or -mm:ss
    def self.normalize_offset(offset)
      return offset if offset.is_a?(String)

      offset ||= Chronic.time_class.now.to_time.utc_offset # get current system's UTC offset if offset is nil
      sign = '+'
      sign = '-' if offset.negative?
      hours = (offset.abs / 3600).to_i.to_s.rjust(2, '0')
      minutes = (offset.abs % 3600).to_s.rjust(2, '0')
      sign + hours + minutes
    end
  end
end
