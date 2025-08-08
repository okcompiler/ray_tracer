# frozen_string_literal: true

require_relative 'tuple_methods'

module RayTracer
  module Tuples
    class Color
      include TupleMethods

      class << self
        def black  = new(0, 0, 0)
        def white  = new(1, 1, 1)
        def red    = new(1, 0, 0)
        def green  = new(0, 1, 0)
        def blue   = new(0, 0, 1)
        def purple = new(1, 0, 1)
      end

      attr_reader :red, :green, :blue

      def initialize(red, green, blue)
        @red   = red.to_f
        @green = green.to_f
        @blue  = blue.to_f
      end

      def tuple
        @tuple ||= [red, green, blue]
      end
      alias to_a tuple

      def +(other)
        assert_type!(obj: other, type: self.class)
        super
      end

      def -(other)
        assert_type!(obj: other, type: self.class)
        super
      end

      def *(other)
        return super unless other.is_a?(self.class)

        self.class.new(*multiply_point(other))
      end

      private

      def multiply_point(other)
        tuple.zip(other.tuple).map do |attribute_pair|
          attribute_pair.reduce(:*)
        end
      end
    end
  end
end
