# frozen_string_literal: true

module Tuple
  attr_reader :x, :y, :z, :w

  def ==(other)
    return false unless other.is_a?(self.class)

    equal_within_delta(x, other.x) &&
      equal_within_delta(y, other.y) &&
      equal_within_delta(z, other.z)
  end
  alias eql? ==

  def hash
    [x, y, z, w].hash
  end

  def equal_within_delta(a, b)
    (a - b).abs < Float::EPSILON
  end
end

class Point
  include Tuple

  def initialize(x: 0.0, y: 0.0, z: 0.0)
    @x = x
    @y = y
    @z = z
    @w = 1.0
  end
end

class Vector
  include Tuple

  def initialize(x: 0.0, y: 0.0, z: 0.0)
    @x = x
    @y = y
    @z = z
    @w = 0.0
  end
end
