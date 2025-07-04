# frozen_string_literal: true

module RayTracer
  module NewTuples
    class Color
      attr_reader :red, :green, :blue

      def initialize(red:, green:, blue:)
        @red = red
        @green = green
        @blue = blue
      end
    end
  end
end
