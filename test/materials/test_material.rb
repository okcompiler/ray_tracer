# frozen_string_literal: true

require_relative '../test_helper'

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
