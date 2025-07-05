# frozen_string_literal: true

require_relative 'ray_tracer/tuples/point'
require_relative 'ray_tracer/tuples/vector'
require_relative 'ray_tracer/tuples/color'
require_relative 'ray_tracer/canvas'

module RayTracer
  Point  = Tuples::Point
  Vector = Tuples::Vector
  Color  = Tuples::Color
end
