# frozen_string_literal: true

module RayTracer
  class World
    include Math

    MAX_RECURSIVE_CALLS = 4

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

    def shade_hit(computations:, remaining: MAX_RECURSIVE_CALLS)
      lights.map do |light|
        surface = computations.object.material.lighting(
          object: computations.object,
          light:,
          point: computations.over_point,
          eye_vector: computations.eye_vector,
          normal_vector: computations.normal_vector,
          in_shadow: shadowed_at?(point: computations.over_point, light:)
        )

        reflected = reflected_color(computations:, remaining:)
        refracted = refracted_color(computations:, remaining:)

        if computations.object.material.reflective.positive? && computations.object.material.transparency.positive?
          reflectance = computations.schlick
          surface + (reflected * reflectance) + (refracted * (1 - reflectance))
        else
          surface + reflected + refracted
        end
      end.reduce(:+)
    end

    def color_at(ray:, remaining: MAX_RECURSIVE_CALLS)
      intersections = intersect_with(ray:)

      return Color.black unless intersections.hit?

      shade_hit(computations: intersections.hit.prepare_computations(ray:), remaining:)
    end

    def shadowed_at?(point:, light:)
      # NOTE: Not sure how this will work with multiple light sources.
      ray, magnitude = light.shadow_ray_from(point:)
      intersections = intersect_with(ray:)

      intersections.hit? && intersections.hit.t < magnitude
    end

    def reflected_color(computations:, remaining:)
      return Color.black if remaining <= 0 || computations.object.material.reflective.zero?

      reflect_ray = Ray.new(origin: computations.over_point, direction: computations.reflect_vector)
      color = color_at(ray: reflect_ray, remaining: remaining - 1)

      color * computations.object.material.reflective
    end

    def refracted_color(computations:, remaining:)
      return Color.black if remaining <= 0 || computations.object.material.transparency.zero?

      # NOTE: Snell's Law.
      cos_i = computations.eye_vector.dot(computations.normal_vector)
      sin2_t = (computations.n_ratio**2) * (1 - (cos_i**2))

      return Color.black if sin2_t > 1

      cos_t = sqrt(1.0 - sin2_t)
      direction = (computations.normal_vector * ((computations.n_ratio * cos_i) - cos_t)) - (computations.eye_vector * computations.n_ratio)
      refract_ray = Ray.new(origin: computations.under_point, direction:)

      color_at(ray: refract_ray, remaining: remaining - 1) * computations.object.material.transparency
    end
  end
end
