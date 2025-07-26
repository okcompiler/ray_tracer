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

      @computations.point         = ray.position(t: @computations.t)
      @computations.eye_vector    = -ray.direction
      @computations.normal_vector = @computations.object.normal_at(world_point: @computations.point)

      @computations
    end

    class Computations
      extend Forwardable

      attr_accessor :point, :eye_vector, :normal_vector
      attr_reader :intersection

      def_delegators :intersection, :t, :object

      def initialize(intersection:)
        @intersection = intersection
      end
    end
  end
end
