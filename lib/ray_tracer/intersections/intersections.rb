# frozen_string_literal: true

module RayTracer
  class Intersections
    include Enumerable
    extend Forwardable

    def_delegators :list, :[], :empty?, :<<, :length, :size

    def initialize(*args)
      @list = args
    end

    def each(*, &)
      list.each(*, &)
    end

    # NOTE: The default #sort and #sort! will return an instance
    # of Array, not Intersections.
    def sort
      self.class.new(*super)
    end

    def sort!
      list.sort!
      self
    end

    protected

    attr_reader :list
  end
end
