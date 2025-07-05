# frozen_string_literal: true

module RayTracer
  module Tuples
    module TupleMethods
      def ==(other)
        return false unless other.is_a?(self.class)

        tuple.zip(other.tuple).all? { within_delta?(it.first, it.last) }
      end
      alias eql? ==

      def hash = tuple.hash

      def +(other)
        self.class.new(*tuple.zip(other.tuple).map(&:sum))
      end

      def -(other)
        self.class.new(*tuple.zip(other.tuple).map { it.reduce(:-) })
      end

      def *(other)
        assert_type!(obj: other, type: Numeric)

        self.class.new(*multiply_scalar(other.to_f))
      end

      # This allows things like scalar * tuple AND tuple * scalar
      def coerce(other) = [self, other]

      private

      def within_delta?(a, b) = (a - b).abs < Float::EPSILON

      def assert_type!(obj:, type:)
        raise TypeError unless obj.is_a?(type)
      end

      def multiply_scalar(other) = tuple.map { it * other }
    end
  end
end
