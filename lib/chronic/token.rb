# frozen_string_literal: true

module Chronic
  # A single word from the input string together with the Tag objects that
  # Chronic's scanners have attached to it. Tokens are the unit the parser
  # matches its handler patterns against.
  class Token
    attr_accessor :word, :tags

    attr_reader :text, :position

    def initialize(word, text = nil, position = 0)
      @word = word
      @tags = []
      @text = text
      @position = position
    end

    def ==(other)
      other.word == @word.downcase
    end

    # Tag this token with the specified tag.
    #
    # new_tag - The new Tag object.
    #
    # Returns nothing.
    def tag(new_tag)
      @tags << new_tag if new_tag
    end

    # Remove all tags of the given class.
    #
    # tag_class - The tag Class to remove.
    #
    # Returns nothing.
    def untag(tag_class)
      @tags.delete_if { |m| m.is_a? tag_class }
    end

    # Returns true if this token has any tags.
    def tagged?
      @tags.size.positive?
    end

    # tag_class - The tag Class to search for.
    #
    # Returns The first Tag that matches the given class.
    def get_tag(tag_class)
      @tags.find { |m| m.is_a? tag_class }
    end

    # Print this Token in a pretty way
    def to_s
      "#{@word}(#{@tags.join(', ')}) "
    end

    def inspect
      to_s
    end
  end
end
