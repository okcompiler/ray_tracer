# frozen_string_literal: true

module RayTracer
  module FloatUtils
    # NOTE: Adjust this value if problems arise due to low precision.
    # Its original value was Float::EPSILON.
    DELTA = 0.00001

    def within_delta?(a, b) = (a - b).abs < DELTA
  end
end
