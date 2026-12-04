module Day02
  ORDER = %w[r o y g b v]

  class Colors
    class << self
      def measure(color_1, color_2)
        if color_1 == color_2
          ORDER.size
        else
          current = ORDER.find_index(color_1)
          ORDER.rotate(current).find_index(color_2)
        end
      end

      def at(position) = ORDER[position % ORDER.size]
    end
  end

  class Optimizer
    def initialize(program)
      @original = program.each_char.to_a
      @optimized = ""
    end

    def optimize!
      until @original.empty?
        next_color = extract_max!
        @optimized += next_color
      end

      @optimized
    end

    private

    def current_color = @optimized[-1] || "r"

    def extract_max!
      color = max
      remove! color
    end

    def max
      @original.max_by do |color|
        Colors.measure(current_color, color)
      end
    end

    def remove!(color)
      index_to_remove = @original.index(color)
      @original.delete_at(index_to_remove)
    end
  end

  class Robot
    attr_reader :position

    def initialize
      @position = 0
    end

    def to_next(color)
      @position += Colors.measure(current_color, color)
    end

    def execute(program)
      program.each_char(&method(:to_next))
      @position
    end

    private

    def current_color = Colors.at(@position)
  end

  class << self
    def part_one(input)
      program = input.first
      Robot.new.execute(program)
    end

    def part_two(input)
      program = Optimizer.new(input.first).optimize!
      Robot.new.execute(program)
    end
  end
end
