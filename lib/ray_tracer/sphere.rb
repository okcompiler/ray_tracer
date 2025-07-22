# frozen_string_literal: true

module RayTracer
  # NOTE: All spheres assume an origin at (x: 0, y: 0, z: 0)
  # and a radius of 1 (unit sphere).
  class Sphere
    include Math

    attr_reader :center

    def initialize
      @center = Point.origin
    end

    def id
      object_id
    end

    def intersect_with(ray:)
      sphere_to_ray = ray.origin - center

      a = ray.direction.dot(ray.direction)
      b = 2 * ray.direction.dot(sphere_to_ray)
      c = sphere_to_ray.dot(sphere_to_ray) - 1

      discriminant = (b**2) - (4 * a * c)

      if discriminant.negative?
        Intersections.new
      else
        t1 = (-b - sqrt(discriminant)) / (2 * a)
        t2 = (-b + sqrt(discriminant)) / (2 * a)

        intersection1 = Intersection.new(t: t1, object: self)
        intersection2 = Intersection.new(t: t2, object: self)

        # NOTE: This will initialize with a sorted list
        Intersections.new(intersection1, intersection2)
      end
    end
  end
end
