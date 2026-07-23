# frozen_string_literal: true

module Chronic
  # Pairs a token pattern with the parser method that should build a span when
  # that pattern matches. Handlers are declared in the Definitions subclasses
  # and evaluated by the Parser.
  class Handler
    attr_reader :pattern, :handler_method

    # pattern        - An Array of patterns to match tokens against.
    # handler_method - A Symbol representing the method to be invoked
    #   when a pattern matches.
    def initialize(pattern, handler_method)
      @pattern = pattern
      @handler_method = handler_method
    end

    # tokens - An Array of tokens to process.
    # definitions - A Hash of definitions to check against.
    #
    # Returns true if a match is found.
    def match(tokens, definitions)
      token_index = 0
      @pattern.each do |elements|
        was_optional = false
        elements = [elements] unless elements.is_a?(Array)

        elements.each_index do |i|
          name = elements[i].to_s
          optional = name[-1, 1] == '?'
          name = name.chop if optional

          case elements[i]
          when Symbol
            if tags_match?(name, tokens, token_index)
              token_index += 1
              break
            elsif optional
              was_optional = true
              next
            elsif i + 1 < elements.count
              next
            else
              return false unless was_optional
            end

          when String
            return true if optional && token_index == tokens.size

            raise "Invalid subset #{name} specified" unless definitions.key?(name.to_sym)

            sub_handlers = definitions[name.to_sym]

            sub_handlers.each do |sub_handler|
              return true if sub_handler.match(tokens[token_index..tokens.size], definitions)
            end
          else
            raise "Invalid match type: #{elements[i].class}"
          end
        end
      end

      return false if token_index != tokens.size

      true
    end

    def invoke(type, tokens, parser, options)
      if Chronic.debug
        puts "-#{type}"
        puts "Handler: #{@handler_method}"
      end

      parser.send(@handler_method, tokens, options)
    end

    # other - The other Handler object to compare.
    #
    # Returns true if these Handlers match.
    def ==(other)
      @pattern == other.pattern
    end

    private

    def tags_match?(name, tokens, token_index)
      klass = Chronic.const_get(name.to_s.gsub(/(?:^|_)(.)/) { $1.upcase })

      return false unless tokens[token_index]

      tokens[token_index].tags.any?(klass)
    end
  end
end
