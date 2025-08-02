# frozen_string_literal: true

module RayTracer
  module Shapes
    # NOTE: All planes are assumed to be in the xz plane upon instantiation.
    class Plane < BaseShape
      include FloatUtils

      # TODO: This might be an "Intersectable" duck type. Might be extractable to
      # a module or something else.
      def local_intersect_with(local_ray:)
        return Intersections.new if within_delta?(local_ray.direction.y, 0.0)

        t = -local_ray.origin.y / local_ray.direction.y
        intersection = Intersection.new(t:, object: self)
        Intersections.new(intersection)
      end

      def local_normal_at(**)
        Vector.new(0, 1, 0)
      end
    end
  end
end
