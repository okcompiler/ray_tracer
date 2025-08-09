# frozen_string_literal: true

module RayTracer
  class Intersections
    include Enumerable
    extend Forwardable

    # TODO: Any create or update methods like #<< might need to go
    # through a proxy, so that the internal list remains sorted.
    def_delegators :list, :[], :empty?, :<<, :length, :size, :last

    def initialize(*args)
      # NOTE: Always initialize with a sorted list
      @list = args.sort

      args.each { |intersection| intersection.intersections = self }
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

    def hit
      # NOTE: Find the lowest, non-negative number or return nil.
      # Assume that a t value of 0 is not considered a hit for now.
      # This works because the list is sorted upon instantiation.
      @hit ||= find { |intersection| intersection.t.positive? }
    end

    def hit?
      hit ? true : false
    end

    def +(other)
      raise TypeError unless other.is_a?(self.class)

      self.class.new(*(list + other.list))
    end

    protected

    attr_reader :list
  end
end
