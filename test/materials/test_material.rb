# frozen_string_literal: true

require 'test_helper'

class TestMaterial < Minitest::Test
  def test_default_material
    material = RayTracer::Material.new

    assert_equal RayTracer::Color.white, material.color
    assert_in_delta 0.1, material.ambient, DELTA
    assert_in_delta 0.9, material.diffuse, DELTA
    assert_in_delta 0.9, material.specular, DELTA
    assert_in_delta 200.0, material.shininess, DELTA
  end
end

class TestMaterialLighting < Minitest::Test
  include Math

  def setup
    @material = RayTracer::Material.new
    @origin = RayTracer::Point.origin
    @object = RayTracer::Sphere.new
  end

  def test_lighting_with_the_eye_between_the_light_and_the_surface
    eye_vector = RayTracer::Vector.new(0, 0, -1)
    normal_vector = RayTracer::Vector.new(0, 0, -1)

    light = RayTracer::Light.new(
      position: RayTracer::Point.new(0, 0, -10),
      intensity: RayTracer::Color.white
    )

    result = @material.lighting(object: @object, light:, point: @origin, eye_vector:, normal_vector:)

    assert_equal RayTracer::Color.new(1.9, 1.9, 1.9), result
  end

  def test_lighting_with_the_eye_between_light_and_surface_eye_offset_45_degrees
    eye_vector = RayTracer::Vector.new(0, sqrt(2) / 2, -sqrt(2) / 2)
    normal_vector = RayTracer::Vector.new(0, 0, -1)

    light = RayTracer::Light.new(
      position: RayTracer::Point.new(0, 0, -10),
      intensity: RayTracer::Color.white
    )

    result = @material.lighting(object: @object, light:, point: @origin, eye_vector:, normal_vector:)

    assert_equal RayTracer::Color.white, result
  end

  def test_lighting_with_the_eye_opposite_the_surface_light_offset_45_degrees
    eye_vector = RayTracer::Vector.new(0, 0, -1)
    normal_vector = RayTracer::Vector.new(0, 0, -1)

    light = RayTracer::Light.new(
      position: RayTracer::Point.new(0, 10, -10),
      intensity: RayTracer::Color.white
    )

    result = @material.lighting(object: @object, light:, point: @origin, eye_vector:, normal_vector:)

    assert_equal RayTracer::Color.new(0.7364, 0.7364, 0.7364), result
  end

  def test_lighting_with_the_eye_in_the_path_of_the_reflection_vector
    eye_vector = RayTracer::Vector.new(0, -sqrt(2) / 2, -sqrt(2) / 2)
    normal_vector = RayTracer::Vector.new(0, 0, -1)

    light = RayTracer::Light.new(
      position: RayTracer::Point.new(0, 10, -10),
      intensity: RayTracer::Color.white
    )

    result = @material.lighting(object: @object, light:, point: @origin, eye_vector:, normal_vector:)

    assert_equal RayTracer::Color.new(1.6364, 1.6364, 1.6364), result
  end

  def test_lighting_with_the_light_behind_the_surface
    eye_vector = RayTracer::Vector.new(0, 0, -1)
    normal_vector = RayTracer::Vector.new(0, 0, -1)

    light = RayTracer::Light.new(
      position: RayTracer::Point.new(0, 0, 10),
      intensity: RayTracer::Color.white
    )

    result = @material.lighting(object: @object, light:, point: @origin, eye_vector:, normal_vector:)

    assert_equal RayTracer::Color.new(0.1, 0.1, 0.1), result
  end

  def test_lighting_with_the_surface_in_shadow
    eye_vector = RayTracer::Vector.new(0, 0, -1)
    normal_vector = RayTracer::Vector.new(0, 0, -1)

    light = RayTracer::Light.new(
      position: RayTracer::Point.new(0, 0, -10),
      intensity: RayTracer::Color.white
    )

    in_shadow = true

    result = @material.lighting(object: @object, light:, point: @origin, eye_vector:, normal_vector:, in_shadow:)

    assert_equal RayTracer::Color.new(0.1, 0.1, 0.1), result
  end

  def test_lighting_with_a_pattern_applied
    white = RayTracer::Color.white
    black = RayTracer::Color.black
    @material.pattern = RayTracer::Patterns::Stripes.new(a: white, b: black)
    @material.ambient = 1
    @material.diffuse = 0
    @material.specular = 0

    eye_vector = RayTracer::Vector.new(0, 0, -1)
    normal_vector = RayTracer::Vector.new(0, 0, -1)

    light = RayTracer::Light.new(
      position: RayTracer::Point.new(0, 0, -10),
      intensity: RayTracer::Color.white
    )

    color1 = @material.lighting(
      object: @object,
      light:,
      point: RayTracer::Point.new(0.9, 0, 0),
      eye_vector:,
      normal_vector:
    )

    color2 = @material.lighting(
      object: @object,
      light:,
      point: RayTracer::Point.new(1.1, 0, 0),
      eye_vector:,
      normal_vector:
    )

    assert_equal white, color1
    assert_equal black, color2
  end

  def test_reflectivity_for_the_default_material
    assert_in_delta 0.0, @material.reflective, DELTA
  end

  def test_transparency_and_refractive_index_for_the_default_material
    assert_in_delta 0.0, @material.transparency
    assert_in_delta 1.0, @material.refractive_index
  end
end
