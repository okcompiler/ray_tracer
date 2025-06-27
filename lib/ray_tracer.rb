# frozen_string_literal: true

class Tuple
  attr_reader :x, :y, :z, :w

  def self.build(x: 0.0, y: 0.0, z: 0.0, w: 0.0)
    return Point.new(x:, y:, z:) if w.positive?

    Vector.new(x:, y:, z:)
  end
end

class Point
  attr_reader :x, :y, :z, :w

  def initialize(x: 0.0, y: 0.0, z: 0.0)
    @x = x
    @y = y
    @z = z
    @w = 1.0
  end
end

class Vector
end
