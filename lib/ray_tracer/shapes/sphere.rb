# frozen_string_literal: true

module RayTracer
  module Shapes
    # NOTE: All spheres assume an origin at (x: 0, y: 0, z: 0)
    # and a radius of 1 (unit sphere).
    class Sphere < BaseShape
      class << self
        def glass
          new(material: Material.new(transparency: 1, refractive_index: 1.5))
        end
      end

      attr_reader :center

      def initialize(**)
        super
        @center = Point.origin
      end

      def id
        object_id
      end

      # TODO: This might be an "Intersectable" duck type. Might be extractable to
      # a module or something else.
      def local_intersect_with(local_ray:)
        sphere_to_ray = local_ray.origin - center

        a = local_ray.direction.dot(local_ray.direction)
        b = 2 * local_ray.direction.dot(sphere_to_ray)
        c = sphere_to_ray.dot(sphere_to_ray) - 1

        discriminant = (b**2) - (4 * a * c)

        if discriminant.negative?
          Intersections.new
        else
          t1 = (-b - sqrt(discriminant)) / (2 * a)
          t2 = (-b + sqrt(discriminant)) / (2 * a)

          intersection1 = Intersection.new(t: t1, object: self)
          intersection2 = Intersection.new(t: t2, object: self)

          # NOTE: This will initialize with a sorted list.
          Intersections.new(intersection1, intersection2)
        end
      end

      def local_normal_at(local_point:)
        local_point - Point.origin
      end
    end
  end
end
