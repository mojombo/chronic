# frozen_string_literal: true

require 'helper'

# Focused unit tests that exercise the smaller collaborators and the
# defensive branches that the higher level parsing specs do not reach.
class TestCoverage < TestCase
  def setup
    # Wed Aug 16 14:00:00 local 2006
    @now = Time.local(2006, 8, 16, 14, 0, 0, 0)
  end

  # -- Chronic::Tokenizer ----------------------------------------------------

  def test_char_type_classifies_every_branch
    assert_equal :period, Chronic::Tokenizer.char_type('.')
    assert_equal :letter, Chronic::Tokenizer.char_type('a')
    assert_equal :digit, Chronic::Tokenizer.char_type('7')
    assert_equal :space, Chronic::Tokenizer.char_type(' ')
    assert_equal :punct, Chronic::Tokenizer.char_type('!')
    assert_equal :other, Chronic::Tokenizer.char_type('€')
  end

  # -- Chronic::Token --------------------------------------------------------

  def test_token_equality_is_case_insensitive
    token = Chronic::Token.new('Sunday')
    other = Chronic::Token.new('sunday')
    assert_equal true, token == other
  end

  # -- Chronic::Season -------------------------------------------------------

  def test_season_after_and_before
    assert_equal :summer, Chronic::Season.season_after(:spring)
    assert_equal :winter, Chronic::Season.season_before(:spring)
  end

  # -- Chronic::Date ---------------------------------------------------------

  def test_date_month_overflow
    assert Chronic::Date.month_overflow?(2000, 2, 30) # leap year February
    refute Chronic::Date.month_overflow?(2000, 2, 29)
    assert Chronic::Date.month_overflow?(2001, 2, 29) # non-leap February
    refute Chronic::Date.month_overflow?(2001, 1, 31)
  end

  # -- Chronic::Tag / Chronic::Repeater base classes -------------------------

  def test_tag_scan_is_abstract
    assert_raises(NotImplementedError) { Chronic::Tag.scan([], {}) }
  end

  def test_repeater_width_is_abstract
    assert_raises(RuntimeError) { Chronic::Repeater.new(:generic).width }
  end

  def test_repeater_next_and_this_require_a_start_point
    assert_raises(RuntimeError) { Chronic::Repeater.new(:generic).next(:future) }
    assert_raises(RuntimeError) { Chronic::Repeater.new(:generic).this(:future) }
  end

  # -- Chronic::Definitions / Dictionary -------------------------------------

  def test_definitions_base_class_is_abstract
    assert_raises(RuntimeError) { Chronic::Definitions.new.definitions }
  end

  def test_span_dictionary_lookup
    handlers = Chronic::SpanDictionary.new[:date]
    assert_kind_of Array, handlers
    assert(handlers.all?(Chronic::Handler))
  end

  # -- Chronic::Handler defensive branches -----------------------------------

  def test_handler_raises_on_invalid_subset
    handler = Chronic::Handler.new(['bogus'], :handler)
    token = Chronic::Token.new('friday')
    token.tag(Chronic::RepeaterDayName.new(:friday))
    assert_raises(RuntimeError) { handler.match([token], {}) }
  end

  def test_handler_raises_on_invalid_match_type
    handler = Chronic::Handler.new([123], :handler)
    token = Chronic::Token.new('friday')
    token.tag(Chronic::RepeaterDayName.new(:friday))
    assert_raises(RuntimeError) { handler.match([token], {}) }
  end

  # -- Chronic::Handlers defensive branches ----------------------------------

  def test_get_anchor_rejects_unknown_grabber
    parser = Chronic::Parser.new
    parser.now = @now

    grabber = Chronic::Token.new('bogus')
    grabber.tag(Chronic::Grabber.new(:bogus))
    repeater = Chronic::Token.new('day')
    repeater.tag(Chronic::RepeaterDay.new(:day))

    assert_raises(RuntimeError) { parser.send(:get_anchor, [grabber, repeater], {}) }
  end

  def test_handlers_month_overflow_swallows_bad_month
    parser = Chronic::Parser.new
    parser.now = @now
    assert_equal false, parser.send(:month_overflow?, 2006, 13, 5)
  end

  # A time class whose constructors always fail, used to drive the
  # "invalid date" rescue branches in the handlers.
  class ExplodingTimeClass
    def self.now
      Time.now
    end

    def self.local(*)
      raise ArgumentError, 'argument out of range'
    end

    def self.parse(*)
      raise ArgumentError, 'argument out of range'
    end
  end

  def test_handlers_return_nil_on_invalid_dates
    original = Chronic.time_class
    Chronic.time_class = ExplodingTimeClass
    strings = [
      'may 27 2007',        # handle_rmn_sd_sy
      'may 27th 2007',      # handle_rmn_od_sy
      '27th may 2007',      # handle_od_rmn_sy
      '2007 may 27th',      # handle_sy_rmn_od
      '5/27/2007',          # handle_sm_sd_sy
      '5/27',               # handle_sm_sd
      '5/2007',             # handle_sm_sy -> handle_year_and_month
      'december 2007',      # handle_rmn_sy (December branch)
      'sunday may 27th',    # handle_rdn_rmn_od
      'sunday may 27th 2007', # handle_rdn_rmn_od_sy
      'sunday 27th',        # handle_rdn_od
      'sunday may 27',      # handle_rdn_rmn_sd
      'sunday may 27 2007', # handle_rdn_rmn_sd_sy
      '15th'                # handle_generic (out-of-range rescue)
    ]
    strings.each do |text|
      assert_nil Chronic.parse(text), "expected #{text.inspect} to parse to nil"
    end
  ensure
    Chronic.time_class = original
  end

  def test_handle_sm_rmn_sy_with_time
    time = Chronic.parse('3-february-2007 16:00', now: @now, guess: :begin)
    assert_equal Time.local(2007, 2, 3, 16), time
  end
end
