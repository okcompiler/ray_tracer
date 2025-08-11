# frozen_string_literal: true

module RayTracer
  class Intersection
    include Comparable

    attr_accessor :intersections
    attr_reader :t, :object, :computations

    def initialize(t:, object:)
      @t          = t
      @object     = object

      # NOTE: @intersections will originally point to nothing, but it is assumed
      # that every Intersection instance will immediately be passed to an
      # Intersections instance after its creation, i.e.:
      #
      # intersection  = Intersection.new(t: 1, object: sphere)
      # intersections = Intersections.new(intersection)
      @intersections = nil
    end

    def <=>(other)
      return unless other.is_a?(Intersection)

      t <=> other.t
    end

    def prepare_computations(ray:)
      @computations ||= Computations.new(intersection: self)
      @computations.compute_for(ray:)
    end

    class Computations
      include Math
      extend Forwardable

      attr_reader :intersection,
                  :point,
                  :eye_vector,
                  :normal_vector,
                  :reflect_vector,
                  :inside,
                  :over_point,
                  :under_point,
                  :n1,
                  :n2

      def_delegators :intersection, :t, :object, :intersections

      def initialize(intersection:)
        @intersection = intersection
      end

      def n_ratio
        @n_ratio ||= n1 / n2
      end

      def compute_for(ray:)
        @point         = ray.position(t:)
        @eye_vector    = -ray.direction
        @normal_vector = object.normal_at(world_point: point)

        if @normal_vector.dot(@eye_vector).negative?
          @inside = true
          @normal_vector = -@normal_vector
        else
          @inside = false
        end

        @reflect_vector = ray.direction.reflect(normal: @normal_vector)
        @over_point = @point + (@normal_vector * FloatUtils::DELTA)
        @under_point = @point - (@normal_vector * FloatUtils::DELTA)
        @n1, @n2 = determine_refractive_indices

        self
      end

      def schlick
        cos = eye_vector.dot(normal_vector)

        if n1 > n2
          sin2_t = (n_ratio**2) * (1.0 - (cos**2))
          return 1.0 if sin2_t > 1.0

          cos_t = sqrt(1.0 - sin2_t)
          cos = cos_t
        end

        r0 = ((n1 - n2) / (n1 + n2))**2
        r0 + ((1 - r0) * ((1 - cos)**5))
      end

      private

      def determine_refractive_indices
        containers = []

        intersections.each do |i|
          if i.equal?(intersection)
            n1 = containers.empty? ? 1.0 : containers.last.material.refractive_index
          end

          containers.delete(i.object) || (containers << i.object)

          next unless i.equal?(intersection)

          n2 = containers.empty? ? 1.0 : containers.last.material.refractive_index

          return [n1, n2]
        end
      end
    end
  end
end
