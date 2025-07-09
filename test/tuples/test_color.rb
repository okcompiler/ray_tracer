# frozen_string_literal: true

require_relative '../test_helper'

class TestColor < Minitest::Test
  def test_a_color_has_a_red_component
    color = RayTracer::Color.new(-0.5, 0.4, 1.7)

    assert_in_delta color.red, -0.5, DELTA
  end

  def test_a_color_has_a_green_component
    color = RayTracer::Color.new(-0.5, 0.4, 1.7)

    assert_in_delta color.green, 0.4, DELTA
  end

  def test_a_color_has_a_blue_component
    color = RayTracer::Color.new(-0.5, 0.4, 1.7)

    assert_in_delta color.blue, 1.7, DELTA
  end

  def test_creating_black_color
    black = RayTracer::Color.black

    [black.red, black.green, black.blue].each do |component|
      assert_predicate component, :zero?
    end
  end

  def test_creating_white_color
    white = RayTracer::Color.white

    [white.red, white.green, white.blue].each do |component|
      assert_in_delta 1.0, component, DELTA
    end
  end

  def test_creating_red_color
    red = RayTracer::Color.red

    [
      [1.0, red.red],
      [0.0, red.green],
      [0.0, red.blue]
    ].each do |expected, actual|
      assert_in_delta expected, actual, DELTA
    end
  end

  def test_creating_green_color
    green = RayTracer::Color.green

    [
      [0.0, green.red],
      [1.0, green.green],
      [0.0, green.blue]
    ].each do |expected, actual|
      assert_in_delta expected, actual, DELTA
    end
  end

  def test_creating_blue_color
    blue = RayTracer::Color.blue

    [
      [0.0, blue.red],
      [0.0, blue.green],
      [1.0, blue.blue]
    ].each do |expected, actual|
      assert_in_delta expected, actual, DELTA
    end
  end
end
