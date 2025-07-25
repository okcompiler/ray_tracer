# frozen_string_literal: true

module RayTracer
  class World
    attr_accessor :objects, :lights

    def initialize
      @objects = []
      @lights  = []
    end
  end
end
