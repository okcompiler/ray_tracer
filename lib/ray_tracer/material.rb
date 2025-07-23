# frozen_string_literal: true

module RayTracer
  class Material
    include FloatUtils

    attr_accessor :color, :ambient, :diffuse, :specular, :shininess

    def initialize(color: Color.white, ambient: 0.1, diffuse: 0.9, specular: 0.9, shininess: 200.0)
      [ambient, diffuse, specular, shininess].each do |arg|
        raise ArgumentError, "#{arg} must be greater than or equal to zero" unless arg >= 0
      end

      @color = color
      @ambient = ambient.to_f     # NOTE: Typically between 0 and 1
      @diffuse = diffuse.to_f     # NOTE: Typically between 0 and 1
      @specular = specular.to_f   # NOTE: Typically between 0 and 1
      @shininess = shininess.to_f # NOTE: Typically between 10 (very large highlight) and 200 (very small highlight), but technically there is no upper bound
    end

    def ==(other)
      return false unless other.is_a?(self.class)

      to_a.zip(other.to_a).all? { it.first == it.last }
    end
    alias eql? ==

    def hash = tuple.hash

    def to_a = [color, ambient, diffuse, specular, shininess]
  end
end
