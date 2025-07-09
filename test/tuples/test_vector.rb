# frozen_string_literal: true

require_relative '../test_helper'

class TestVector < Minitest::Test
  def test_a_vector_has_an_x_component
    vector = RayTracer::Vector.new(4.3, -4.2, 3.1)

    assert_in_delta vector.x, 4.3, DELTA
  end

  def test_a_vector_has_a_y_component
    vector = RayTracer::Vector.new(4.3, -4.2, 3.1)

    assert_in_delta vector.y, -4.2, DELTA
  end

  def test_a_vector_has_a_z_component
    vector = RayTracer::Vector.new(4.3, -4.2, 3.1)

    assert_in_delta vector.z, 3.1, DELTA
  end

  def test_a_vector_has_a_w_component
    vector = RayTracer::Vector.new(4.3, -4.2, 3.1)

    assert_in_delta vector.w, 0.0, DELTA
  end

  def test_a_vector_is_a_tuple
    vector = RayTracer::Vector.new(4.3, -4.2, 3.1)

    assert_instance_of RayTracer::Vector, vector
    refute_instance_of RayTracer::Point, vector
  end

  def test_two_duplicate_vectors_are_equal
    tuple1 = RayTracer::Vector.new(4.3, -4.2, 3.1)
    tuple2 = RayTracer::Vector.new(4.3, -4.2, 3.1)

    assert_equal tuple1, tuple2
  end

  def test_two_different_vectors_are_not_equal
    tuple1 = RayTracer::Vector.new(4.3, -4.2, 3.1)
    tuple2 = RayTracer::Vector.new(0.0, -4.2, 3.1)

    refute_equal tuple1, tuple2
  end
end
