# frozen_string_literal: true

module RayTracer
  class Material
    include FloatUtils

    attr_accessor :color,
                  :ambient,
                  :diffuse,
                  :specular,
                  :shininess,
                  :reflective,
                  :pattern,
                  :transparency,
                  :refractive_index

    def initialize(color: Color.white,
                   ambient: 0.1,
                   diffuse: 0.9,
                   specular: 0.9,
                   shininess: 200.0,
                   reflective: 0.0,
                   transparency: 0.0,
                   refractive_index: 1.0,
                   pattern: nil)
      [ambient, diffuse, specular, shininess].each do |arg|
        raise ArgumentError, "#{arg} must be greater than or equal to zero" unless arg >= 0
      end

      @color = color

      # NOTE: Typically between 0 and 1.
      @ambient  = ambient.to_f
      @diffuse  = diffuse.to_f
      @specular = specular.to_f

      # NOTE: Typically between 10 (very large highlight) and 200 (very small
      # highlight), but technically there is no upper bound.
      @shininess = shininess.to_f

      @reflective       = reflective.to_f
      @transparency     = transparency.to_f
      @refractive_index = refractive_index.to_f
      @pattern          = pattern
    end

    def ==(other)
      return false unless other.is_a?(self.class)

      to_a.zip(other.to_a).all? do |attribute_pair|
        attribute_pair.first == attribute_pair.last
      end
    end
    alias eql? ==

    def hash = tuple.hash

    def to_a = [color, ambient, diffuse, specular, shininess]

    # NOTE: This method uses the Phong reflection model.
    def lighting(object:, light:, point:, eye_vector:, normal_vector:, in_shadow: false)
      effective_color = determine_color(shape: object, world_point: point) * light.intensity
      light_vector = (light.position - point).normalize
      ambient_component = effective_color * ambient

      return ambient_component if in_shadow

      light_dot_normal = light_vector.dot(normal_vector)

      if light_dot_normal.negative?
        diffuse_component = Color.black
        specular_component = Color.black
      else
        diffuse_component = effective_color * diffuse * light_dot_normal
        reflect_vector = -light_vector.reflect(normal: normal_vector)
        reflect_dot_eye = reflect_vector.dot(eye_vector)

        if reflect_dot_eye <= 0
          specular_component = Color.black
        else
          factor = reflect_dot_eye**shininess
          specular_component = light.intensity * specular * factor
        end
      end

      ambient_component + diffuse_component + specular_component
    end

    private

    def determine_color(**)
      if pattern
        pattern.at_shape(**)
      else
        color
      end
    end
  end
end
