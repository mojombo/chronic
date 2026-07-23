# frozen_string_literal: true

require 'helper'

# Verifies the human readable #to_s representation of every Tag and Repeater
# subclass. These strings are used when Chronic runs in debug mode.
class TestToS < TestCase
  def test_tag_to_s
    assert_equal 'grabber-this', Chronic::Grabber.new(:this).to_s
    assert_equal 'pointer-future', Chronic::Pointer.new(:future).to_s
    assert_equal 'ordinal', Chronic::Ordinal.new(5).to_s
    assert_equal 'ordinal-day-5', Chronic::OrdinalDay.new(5).to_s
    assert_equal 'ordinal-month-5', Chronic::OrdinalMonth.new(5).to_s
    assert_equal 'ordinal-year-2005', Chronic::OrdinalYear.new(2005).to_s
    assert_equal 'timezone', Chronic::TimeZone.new(:tz).to_s
  end

  def test_scalar_to_s
    assert_equal 'scalar', Chronic::Scalar.new(5).to_s
    assert_equal 'scalar-wide-2006', Chronic::ScalarWide.new(2006).to_s
    assert_equal 'scalar-subsecond-5', Chronic::ScalarSubsecond.new(5).to_s
    assert_equal 'scalar-second-5', Chronic::ScalarSecond.new(5).to_s
    assert_equal 'scalar-minute-5', Chronic::ScalarMinute.new(5).to_s
    assert_equal 'scalar-hour-5', Chronic::ScalarHour.new(5).to_s
    assert_equal 'scalar-day-5', Chronic::ScalarDay.new(5).to_s
    assert_equal 'scalar-month-5', Chronic::ScalarMonth.new(5).to_s
    assert_equal 'scalar-year-2006', Chronic::ScalarYear.new(2006).to_s
  end

  def test_sign_to_s
    assert_equal 'sign', Chronic::Sign.new(:plus).to_s
    assert_equal 'sign-plus', Chronic::SignPlus.new(:plus).to_s
    assert_equal 'sign-minus', Chronic::SignMinus.new(:minus).to_s
  end

  def test_separator_to_s
    assert_equal 'separator', Chronic::Separator.new(:sep).to_s
    assert_equal 'separator-comma', Chronic::SeparatorComma.new(:comma).to_s
    assert_equal 'separator-dot', Chronic::SeparatorDot.new(:dot).to_s
    assert_equal 'separator-colon', Chronic::SeparatorColon.new(:colon).to_s
    assert_equal 'separator-space', Chronic::SeparatorSpace.new(:space).to_s
    assert_equal 'separator-slash', Chronic::SeparatorSlash.new(:slash).to_s
    assert_equal 'separator-dash', Chronic::SeparatorDash.new(:dash).to_s
    assert_equal 'separator-quote-single_quote', Chronic::SeparatorQuote.new(:single_quote).to_s
    assert_equal 'separator-at', Chronic::SeparatorAt.new(:at).to_s
    assert_equal 'separator-in', Chronic::SeparatorIn.new(:in).to_s
    assert_equal 'separator-on', Chronic::SeparatorOn.new(:on).to_s
    assert_equal 'separator-and', Chronic::SeparatorAnd.new(:and).to_s
    assert_equal 'separator-T', Chronic::SeparatorT.new(:T).to_s
    assert_equal 'separator-W', Chronic::SeparatorW.new(:W).to_s
  end

  def test_repeater_to_s
    assert_equal 'repeater', Chronic::Repeater.new(:generic).to_s
    assert_equal 'repeater-year', Chronic::RepeaterYear.new(:year).to_s
    assert_equal 'repeater-quarter', Chronic::RepeaterQuarter.new(:quarter).to_s
    assert_equal 'repeater-season', Chronic::RepeaterSeason.new(:season).to_s
    assert_equal 'repeater-month', Chronic::RepeaterMonth.new(:month).to_s
    assert_equal 'repeater-monthname-may', Chronic::RepeaterMonthName.new(:may).to_s
    assert_equal 'repeater-fortnight', Chronic::RepeaterFortnight.new(:fortnight).to_s
    assert_equal 'repeater-week', Chronic::RepeaterWeek.new(:week).to_s
    assert_equal 'repeater-weekend', Chronic::RepeaterWeekend.new(:weekend).to_s
    assert_equal 'repeater-weekday', Chronic::RepeaterWeekday.new(:weekday).to_s
    assert_equal 'repeater-day', Chronic::RepeaterDay.new(:day).to_s
    assert_equal 'repeater-dayname-friday', Chronic::RepeaterDayName.new(:friday).to_s
    assert_equal 'repeater-dayportion-morning', Chronic::RepeaterDayPortion.new(:morning).to_s
    assert_equal 'repeater-hour', Chronic::RepeaterHour.new(:hour).to_s
    assert_equal 'repeater-minute', Chronic::RepeaterMinute.new(:minute).to_s
    assert_equal 'repeater-second', Chronic::RepeaterSecond.new(:second).to_s
  end

  def test_repeater_time_to_s
    assert_equal 'repeater-time-3600', Chronic::RepeaterTime.new('01:00').to_s
  end
end
