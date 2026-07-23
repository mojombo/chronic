# frozen_string_literal: true

module Chronic
  # Splits the normalized input string into Token objects on whitespace and
  # classifies individual characters. Used by the parser and the tag scanners.
  module Tokenizer
    # Classify a single character as one of :period, :letter, :digit, :space,
    # :punct or :other.
    def self.char_type(char)
      case char
      when '.'
        :period
      when /[[:alpha:]]/
        :letter
      when /[[:digit:]]/
        :digit
      when /[[:space:]]/
        :space
      when /[[:punct:]]/
        :punct
      else
        :other
      end
    end

    # Split +text+ into an Array of Token objects, one per whitespace
    # separated word.
    def self.tokenize(text)
      tokens = []
      index = 0
      previos_index = 0
      text.each_char do |char|
        type = char_type(char)
        if type == :space
          tokens << Token.new(text[previos_index...index], text, previos_index)
          previos_index = index + 1
        end
        index += 1
      end
      tokens << Token.new(text[previos_index...index], text, previos_index)
      tokens
    end
  end
end
