# frozen_string_literal: true

module RayTracer
  module Shapes
    class BaseShape
      include Math

      attr_accessor :transform, :material

      def initialize(transform: Matrix.identity, material: Material.new)
        @transform = transform
        @material  = material
      end

      def id
        object_id
      end

      def intersect_with(ray:)
        local_ray = ray.transform(matrix: transform.inverse)
        local_intersect_with(local_ray:)
      end

      # NOTE: Must return an instance of Intersections.
      def local_intersect_with(local_ray:)
        raise NotImplementedError, "#{self.class} must implement #local_intersect_with"
      end

      def normal_at(world_point:)
        local_point = transform.inverse * world_point
        local_normal = local_normal_at(local_point:)
        world_normal = transform.submatrix(row: 3, col: 3).inverse.transpose * local_normal
        world_normal.normalize
      end

      # NOTE: Must return an instance of Vector.
      def local_normal_at(local_point:)
        raise NotImplementedError, "#{self.class} must implement #local_normal_at"
      end
    end
  end
end
