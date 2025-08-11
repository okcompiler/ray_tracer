# frozen_string_literal: true

module TestPatternHelper
  def setup_test_pattern
    a = RayTracer::Color.white
    b = RayTracer::Color.black
    @pattern = DummyPattern.new(a:, b:)
  end

  class DummyPattern < RayTracer::Patterns::BasePattern
    def at_point(point:)
      RayTracer::Color.new(point.x, point.y, point.z)
    end
  end
end
