# frozen_string_literal: true

module Chronic
  # Represents a single season as a start/end pair of MiniDate boundaries and
  # provides helpers for stepping between the four seasons.
  class Season
    attr_reader :start, :end

    # start_date - The MiniDate the season begins on.
    # end_date   - The MiniDate the season ends on.
    def initialize(start_date, end_date)
      @start = start_date
      @end = end_date
    end

    # Return the season that is +pointer+ steps away from +season+.
    #
    # season  - A season Symbol (:spring, :summer, :autumn or :winter).
    # pointer - The Integer number of seasons to move (may be negative).
    #
    # Returns a season Symbol.
    def self.find_next_season(season, pointer)
      lookup = %i[spring summer autumn winter]
      next_season_num = (lookup.index(season) + (1 * pointer)) % 4
      lookup[next_season_num]
    end

    # Returns the season Symbol that follows +season+.
    def self.season_after(season)
      find_next_season(season, +1)
    end

    # Returns the season Symbol that precedes +season+.
    def self.season_before(season)
      find_next_season(season, -1)
    end
  end
end
