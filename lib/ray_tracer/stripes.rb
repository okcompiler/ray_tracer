# frozen_string_literal: true

module RayTracer
  class Stripes
    attr_accessor :transform
    attr_reader :a, :b

    def initialize(a:, b:, transform: Matrix.identity)
      @a = a
      @b = b
      @transform = transform
    end

    def stripe_at(point:) = point.x.floor.even? ? a : b

    def stripe_at_object(object:, world_point:)
      # NOTE: Convert world_point to object space, then pattern space.
      stripe_at(point: transform.inverse * (object.transform.inverse * world_point))
    end
  end
end
