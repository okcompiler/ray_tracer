# frozen_string_literal: true

module RayTracer
  class Intersection
    include Comparable

    attr_reader :t, :object

    def initialize(t:, object:)
      @t = t
      @object = object
    end

    def <=>(other)
      return unless other.is_a?(Intersection)

      t <=> other.t
    end
  end
end
