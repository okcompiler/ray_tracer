# frozen_string_literal: true

module RayTracer
  class World
    attr_accessor :objects, :lights

    def initialize
      @objects = []
      @lights  = []
    end

    # TODO: This might be an "Intersectable" duck type. Might be extractable to
    # a module or something else.
    def intersect_with(ray:)
      objects.map { |object| object.intersect_with(ray:) }.reduce(:+)
    end
  end
end
