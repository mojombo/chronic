# frozen_string_literal: true

require 'helper'

# Exercises repeater branches (widths, offsets and the less common +this+
# pointers) that the higher level repeater specs do not otherwise reach.
class TestRepeaterBranches < TestCase
  def setup
    # Wed Aug 16 14:00:00 local 2006
    @now = Time.local(2006, 8, 16, 14, 0, 0, 0)
  end

  def span
    Chronic::Span.new(@now, @now + 1)
  end

  def test_repeater_widths
    assert_equal 2_592_000, Chronic::RepeaterMonth.new(:month).width
    assert_equal 2_592_000, Chronic::RepeaterMonthName.new(:may).width
    assert_equal 1_209_600, Chronic::RepeaterFortnight.new(:fortnight).width
    assert_equal 172_800, Chronic::RepeaterWeekend.new(:weekend).width
    assert_equal 86_400, Chronic::RepeaterWeekday.new(:weekday).width
    assert_equal 3600, Chronic::RepeaterHour.new(:hour).width
    assert_equal 60, Chronic::RepeaterMinute.new(:minute).width
    assert_equal 1, Chronic::RepeaterSecond.new(:second).width
    assert_equal 7_862_400, Chronic::RepeaterSeason.new(:season).width
  end

  def test_repeater_month_this_past
    r = Chronic::RepeaterMonth.new(:month)
    r.start = @now
    span = r.this(:past)
    assert_equal Time.local(2006, 8, 1), span.begin
    assert_equal Time.local(2006, 8, 16), span.end
  end

  def test_repeater_month_this_none
    r = Chronic::RepeaterMonth.new(:month)
    r.start = @now
    span = r.this(:none)
    assert_equal Time.local(2006, 8, 1), span.begin
    assert_equal Time.local(2006, 9, 1), span.end
  end

  def test_repeater_week_this_none
    r = Chronic::RepeaterWeek.new(:week)
    r.start = @now
    span = r.this(:none)
    assert_equal Time.local(2006, 8, 13), span.begin
    assert_equal Time.local(2006, 8, 20), span.end
  end

  def test_repeater_weekend_next_twice
    r = Chronic::RepeaterWeekend.new(:weekend)
    r.start = @now
    first = r.next(:future)
    second = r.next(:future)
    assert_equal first.begin + Chronic::RepeaterWeek::WEEK_SECONDS, second.begin
  end

  def test_repeater_weekday_this
    future = Chronic::RepeaterWeekday.new(:weekday)
    future.start = @now
    assert_equal Time.local(2006, 8, 17), future.this(:future).begin

    past = Chronic::RepeaterWeekday.new(:weekday)
    past.start = @now
    assert_equal Time.local(2006, 8, 15), past.this(:past).begin
  end

  def test_repeater_minute_this
    %i[future past none].each do |pointer|
      r = Chronic::RepeaterMinute.new(:minute)
      r.start = @now
      assert_kind_of Chronic::Span, r.this(pointer)
    end
  end

  def test_repeater_second_next_twice
    r = Chronic::RepeaterSecond.new(:second)
    r.start = @now
    first = r.next(:future)
    second = r.next(:future)
    assert_equal first.begin + 1, second.begin
  end

  def test_repeater_season_this_none_and_offset
    r = Chronic::RepeaterSeason.new(:season)
    r.start = @now
    assert_kind_of Chronic::Span, r.this(:none)

    offset = r.offset(span, 1, :future)
    assert_equal span.begin + Chronic::RepeaterSeason::SEASON_SECONDS, offset.begin
  end

  def test_repeater_season_name_this_and_offset
    %i[future none past].each do |pointer|
      r = Chronic::RepeaterSeasonName.new(:summer)
      r.start = @now
      assert_kind_of Chronic::Span, r.this(pointer)
    end

    r = Chronic::RepeaterSeasonName.new(:summer)
    r.start = @now
    offset = r.offset(span, 1, :future)
    assert_equal span.begin + Chronic::RepeaterYear::YEAR_SECONDS, offset.begin
  end

  def test_repeater_year_offset
    r = Chronic::RepeaterYear.new(:year)
    offset = r.offset(span, 2, :future)
    assert_equal 2008, offset.begin.year
  end

  # -- RepeaterTime internals ------------------------------------------------

  def test_repeater_time_tick_arithmetic
    tick = Chronic::RepeaterTime::Tick.new(60, true)
    assert_equal 60.0, tick.to_f
    assert_equal '60?', tick.to_s
    assert_equal 120, (tick * 2).time
  end

  def test_repeater_time_parses_six_digit_times
    r = Chronic::RepeaterTime.new('093015') # 09:30:15
    r.start = @now
    span = r.next(:future)
    assert_equal 9, span.begin.hour
    assert_equal 30, span.begin.min
    assert_equal 15, span.begin.sec
  end
end
