# frozen_string_literal: true

module RayTracer
  module FloatUtils
    def within_delta?(a, b) = (a - b).abs < Float::EPSILON
  end
end
