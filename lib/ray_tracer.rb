# frozen_string_literal: true

module Tuple
  attr_reader :x, :y, :z, :w

  def ==(other)
    return false unless other.is_a?(self.class)

    within_delta(x, other.x) &&
      within_delta(y, other.y) &&
      within_delta(z, other.z)
  end
  alias eql? ==

  def hash
    [x, y, z, w].hash
  end

  private

  def within_delta(a, b)
    (a - b).abs < Float::EPSILON
  end

  def assert_vector!(obj)
    raise TypeError unless obj.is_a?(Vector)
  end
end

class Point
  include Tuple

  def initialize(x: 0, y: 0, z: 0)
    @x = x.to_f
    @y = y.to_f
    @z = z.to_f
    @w = 1.to_f
  end

  def +(other)
    assert_vector!(other)

    self.class.new(x: x + other.x, y: y + other.y, z: z + other.z)
  end

  def -(other)
    return Vector.new(x: x - other.x, y: y - other.y, z: z - other.z) if other.is_a?(self.class)
    assert_vector!(other)

    self.class.new(x: x - other.x, y: y - other.y, z: z - other.z)
  end
end

class Vector
  include Tuple

  def initialize(x: 0, y: 0, z: 0)
    @x = x.to_f
    @y = y.to_f
    @z = z.to_f
    @w = 0.to_f
  end

  def +(other)
    return other + self if other.is_a?(Point)
    assert_vector!(other)

    self.class.new(x: x + other.x, y: y + other.y, z: z + other.z)
  end

  def -(other)
    assert_vector!(other)

    self.class.new(x: x - other.x, y: y - other.y, z: z - other.z)
  end
end
