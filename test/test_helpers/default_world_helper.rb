# frozen_string_literal: true

module DefaultWorldHelper
  def setup
    light_position = RayTracer::Point.new(-10, 10, -10)
    light_intensity = RayTracer::Color.new(1, 1, 1)
    @light = RayTracer::Light.new(position: light_position, intensity: light_intensity)

    @sphere1 = RayTracer::Sphere.new
    @sphere1.material.color = RayTracer::Color.new(0.8, 1.0, 0.6)
    @sphere1.material.diffuse = 0.7
    @sphere1.material.specular = 0.2

    @sphere2 = RayTracer::Sphere.new
    @sphere2.transform = RayTracer::Matrix.scaling(x: 0.5, y: 0.5, z: 0.5)

    @world = RayTracer::World.new
    @world.objects << @sphere1
    @world.objects << @sphere2
    @world.lights  << @light
  end
  module_function :setup
end
