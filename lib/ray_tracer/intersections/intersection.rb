# frozen_string_literal: true

module RayTracer
  class Intersection
    include Comparable

    attr_reader :t, :object, :computations

    def initialize(t:, object:)
      @t = t
      @object = object
    end

    def <=>(other)
      return unless other.is_a?(Intersection)

      t <=> other.t
    end

    def prepare_computations(ray:)
      @computations ||= Computations.new(intersection: self)
      @computations.compute_for(ray:)
    end

    class Computations
      extend Forwardable

      attr_reader :intersection,
                  :point,
                  :eye_vector,
                  :normal_vector,
                  :reflect_vector,
                  :inside,
                  :over_point

      def_delegators :intersection, :t, :object

      def initialize(intersection:)
        @intersection = intersection
      end

      def compute_for(ray:)
        @point         = ray.position(t:)
        @eye_vector    = -ray.direction
        @normal_vector = object.normal_at(world_point: point)

        if @normal_vector.dot(@eye_vector).negative?
          @inside = true
          @normal_vector = -@normal_vector
        else
          @inside = false
        end

        @reflect_vector = ray.direction.reflect(normal: @normal_vector)
        @over_point = @point + (@normal_vector * FloatUtils::DELTA)

        self
      end
    end
  end
end
