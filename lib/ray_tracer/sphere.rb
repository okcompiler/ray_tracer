# frozen_string_literal: true

module RayTracer
  # NOTE: All spheres assume an origin at (x: 0, y: 0, z: 0)
  # and a radius of 1 (unit sphere).
  class Sphere
    include Math

    attr_accessor :transform, :material
    attr_reader :center

    def initialize(transform: Matrix.identity, material: Material.new)
      @center = Point.origin
      @transform = transform
      @material = material
    end

    def id
      object_id
    end

    # TODO: This might be an "Intersectable" duck type. Might be extractable to
    # a module or something else.
    def intersect_with(ray:)
      transformed_ray = ray.transform(matrix: transform.inverse)

      sphere_to_ray = transformed_ray.origin - center

      a = transformed_ray.direction.dot(transformed_ray.direction)
      b = 2 * transformed_ray.direction.dot(sphere_to_ray)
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

    def normal_at(world_point:)
      object_point = transform.inverse * world_point
      object_normal = object_point - Point.origin
      world_normal = transform.submatrix(row: 3, col: 3).inverse.transpose * object_normal
      world_normal.normalize
    end
  end
end
