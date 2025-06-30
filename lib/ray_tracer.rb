# frozen_string_literal: true

class Tuple
  attr_reader :x, :y, :z, :w

  def initialize(x:, y:, z:, w:)
    @x = x.to_f
    @y = y.to_f
    @z = z.to_f
    @w = w.to_f
  end

  def ==(other)
    return false unless other.is_a?(self.class)

    within_delta?(x, other.x) &&
      within_delta?(y, other.y) &&
      within_delta?(z, other.z) &&
      within_delta?(w, other.w)
  end
  alias eql? ==

  def hash
    [x, y, z, w].hash
  end

  # Negation unary minus operator
  def -@
    self.class.new(x: -x, y: -y, z: -z, w: -w)
  end

  def *(other)
    other = other.to_f
    self.class.new(x: x * other, y: y * other, z: z * other, w: w * other)
  end

  def /(other)
    self * (1.0 / other.to_f)
  end

  # This allows things like scalar * tuple AND tuple * scalar
  def coerce(other)
    [self, other]
  end

  private

  def within_delta?(a, b)
    (a - b).abs < Float::EPSILON
  end

  def assert_vector!(obj)
    raise TypeError unless obj.is_a?(Vector)
  end
end

class Point < Tuple
  def initialize(x: 0, y: 0, z: 0, w: 1)
    super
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

class Vector < Tuple
  def initialize(x: 0, y: 0, z: 0, w: 0)
    super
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

  def magnitude
    @magnitude ||= Math.sqrt((x**2) + (y**2) + (z**2) + (w**2))
  end

  def normalize
    Vector.new(
      x: x / magnitude,
      y: y / magnitude,
      z: z / magnitude,
      w: w / magnitude
    )
  end

  def dot(other)
    (x * other.x) +
      (y * other.y) +
      (z * other.z) +
      (w * other.w)
  end

  def cross(other)
    Vector.new(
      x: (y * other.z) - (z * other.y),
      y: (z * other.x) - (x * other.z),
      z: (x * other.y) - (y * other.x)
    )
  end
end
