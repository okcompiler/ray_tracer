# frozen_string_literal: true

module RayTracer
  class Stripes
    attr_reader :a, :b

    def initialize(a:, b:)
      @a = a
      @b = b
    end

    def stripe_at(point:) = point.x.floor.even? ? a : b
  end
end
