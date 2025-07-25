# frozen_string_literal: true

require 'forwardable'
require_relative '../float_utils'

module RayTracer
  module Tuples
    module TupleMethods
      include FloatUtils
      extend Forwardable

      def_delegator :tuple, :size

      def ==(other)
        return false unless other.is_a?(self.class)

        tuple.zip(other.tuple).all? do |attribute_pair|
          within_delta?(attribute_pair.first, attribute_pair.last)
        end
      end
      alias eql? ==

      def hash = tuple.hash

      def +(other)
        self.class.new(*tuple.zip(other.tuple).map(&:sum))
      end

      def -(other)
        self.class.new(
          *tuple.zip(other.tuple).map { |attribute_pair| attribute_pair.reduce(:-) }
        )
      end

      def *(other)
        assert_type!(obj: other, type: Numeric)

        self.class.new(*multiply_scalar(other.to_f))
      end

      # This allows things like scalar * tuple AND tuple * scalar
      def coerce(other) = [self, other]

      private

      def assert_type!(obj:, type:)
        raise TypeError unless obj.is_a?(type)
      end

      def multiply_scalar(other) = tuple.map { |attribute| attribute * other }
    end
  end
end
