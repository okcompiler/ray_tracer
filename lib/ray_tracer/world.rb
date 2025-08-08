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
        surface = computations.object.material.lighting(
          object: computations.object,
          light:,
          point: computations.over_point,
          eye_vector: computations.eye_vector,
          normal_vector: computations.normal_vector,
          in_shadow: shadowed_at?(point: computations.over_point, light:)
        )

        reflected = reflected_color(computations:)

        surface + reflected
      end.reduce(:+)
    end

    def color_at(ray:)
      intersections = intersect_with(ray:)

      return Color.black unless intersections.hit?

      shade_hit(computations: intersections.hit.prepare_computations(ray:))
    end

    def shadowed_at?(point:, light:)
      # NOTE: Not sure how this will work with multiple light sources.
      ray, magnitude = light.shadow_ray_from(point:)
      intersections = intersect_with(ray:)

      intersections.hit? && intersections.hit.t < magnitude
    end

    def reflected_color(computations:)
      return Color.black if computations.object.material.reflective.zero?

      reflect_ray = Ray.new(origin: computations.over_point, direction: computations.reflect_vector)
      color = color_at(ray: reflect_ray)

      color * computations.object.material.reflective
    end
  end
end
