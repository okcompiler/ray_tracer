# frozen_string_literal: true

module RayTracer
  class World
    MAX_REFLECTIONS = 4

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

    def shade_hit(computations:, remaining_reflections: MAX_REFLECTIONS)
      lights.map do |light|
        surface = computations.object.material.lighting(
          object: computations.object,
          light:,
          point: computations.over_point,
          eye_vector: computations.eye_vector,
          normal_vector: computations.normal_vector,
          in_shadow: shadowed_at?(point: computations.over_point, light:)
        )

        reflected = reflected_color(computations:, remaining_reflections:)

        surface + reflected
      end.reduce(:+)
    end

    def color_at(ray:, remaining_reflections: MAX_REFLECTIONS)
      intersections = intersect_with(ray:)

      return Color.black unless intersections.hit?

      shade_hit(computations: intersections.hit.prepare_computations(ray:), remaining_reflections:)
    end

    def shadowed_at?(point:, light:)
      # NOTE: Not sure how this will work with multiple light sources.
      ray, magnitude = light.shadow_ray_from(point:)
      intersections = intersect_with(ray:)

      intersections.hit? && intersections.hit.t < magnitude
    end

    def reflected_color(computations:, remaining_reflections:)
      return Color.black if remaining_reflections <= 0 || computations.object.material.reflective.zero?

      reflect_ray = Ray.new(origin: computations.over_point, direction: computations.reflect_vector)
      color = color_at(ray: reflect_ray, remaining_reflections: remaining_reflections - 1)

      color * computations.object.material.reflective
    end

    def refracted_color(computations:, remaining_refractions:)
      return Color.black if remaining_refractions <= 0 || computations.object.material.transparency.zero?

      # NOTE: Snell's Law.
      n_ratio = computations.n1 / computations.n2
      cos_i = computations.eye_vector.dot(computations.normal_vector)
      sin2_t = (n_ratio**2) * (1 - (cos_i**2))

      return Color.black if sin2_t > 1

      Color.white
    end
  end
end
