# frozen_string_literal: true

module RayTracer
  class World
    attr_accessor :objects, :lights

    def initialize
      @objects = []
      @lights  = []
    end

    def add_objects(*args)
      objects.concat(args)
    end

    def add_lights(*args)
      lights.concat(args)
    end

    # TODO: This might be an "Intersectable" duck type. Might be extractable to
    # a module or something else.
    def intersect_with(ray:)
      objects.map { |object| object.intersect_with(ray:) }.reduce(:+)
    end

    def shade_hit(computations:)
      lights.map do |light|
        computations.object.material.lighting(
          light:,
          position: computations.point,
          eye_vector: computations.eye_vector,
          normal_vector: computations.normal_vector
        )
      end.reduce(:+)
    end

    def color_at(ray:)
      intersections = intersect_with(ray:)

      return Color.black unless intersections.hit?

      shade_hit(computations: intersections.hit.prepare_computations(ray:))
    end
  end
end
