module RayTracer
  module NewTuples
    module TupleMethods
      # This allows things like scalar * tuple AND tuple * scalar
      def coerce(other)
        [self, other]
      end

      private

      def within_delta?(a, b)
        (a - b).abs < Float::EPSILON
      end

      def assert_type!(obj:, type:)
        raise TypeError unless obj.is_a?(type)
      end
    end
  end
end
