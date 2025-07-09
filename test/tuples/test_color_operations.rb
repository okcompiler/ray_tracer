# frozen_string_literal: true

require_relative '../test_helper'

class TestColorOperations < Minitest::Test
  def test_adding_two_colors
    color1 = RayTracer::Color.new(0.9, 0.6, 0.75)
    color2 = RayTracer::Color.new(0.7, 0.1, 0.25)

    assert_equal color1 + color2, RayTracer::Color.new(1.6, 0.7, 1.0)
  end

  def test_adding_color_and_another_object
    color = RayTracer::Color.new(0, 0, 0)
    vector = RayTracer::Vector.new(0, 0, 0)

    assert_raises(TypeError) { color + vector }
  end

  def test_substracting_two_colors
    color1 = RayTracer::Color.new(0.9, 0.6, 0.75)
    color2 = RayTracer::Color.new(0.7, 0.1, 0.25)

    assert_equal color1 - color2, RayTracer::Color.new(0.2, 0.5, 0.5)
  end

  def test_substracting_other_object_from_color
    color = RayTracer::Color.new(0, 0, 0)
    vector = RayTracer::Vector.new(0, 0, 0)

    assert_raises(TypeError) { color - vector }
  end

  def test_multiplying_a_color_by_a_scalar
    color = RayTracer::Color.new(0.2, 0.3, 0.4)
    scalar = 2

    assert_equal color * scalar, RayTracer::Color.new(0.4, 0.6, 0.8)
  end

  def test_multiplying_a_scalar_by_a_color
    color = RayTracer::Color.new(0.2, 0.3, 0.4)
    scalar = 2

    assert_equal scalar * color, RayTracer::Color.new(0.4, 0.6, 0.8)
  end

  def test_multiplying_two_colors
    color1 = RayTracer::Color.new(1, 0.2, 0.4)
    color2 = RayTracer::Color.new(0.9, 1, 0.1)

    assert_equal color1 * color2, RayTracer::Color.new(0.9, 0.2, 0.04)
  end

  def test_multiplying_a_color_by_another_object
    color = RayTracer::Color.new(0, 0, 0)
    vector = RayTracer::Vector.new(0, 0, 0)

    assert_raises(TypeError) { color * vector }
  end
end
