# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/ray_tracer'

class TupleTest < Minitest::Test
  DELTA = Float::EPSILON

  def test_a_tuple_is_a_point
    a = Tuple.build(x: 4.3, y: -4.2, z: 3.1, w: 1.0)

    assert_in_delta a.x, 4.3, DELTA
    assert_in_delta a.y, -4.2, DELTA
    assert_in_delta a.z, 3.1, DELTA
    assert_in_delta a.w, 1.0, DELTA
    assert_instance_of Point, a
    refute_instance_of Vector, a
  end
end
