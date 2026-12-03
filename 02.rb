module Day02
  class Robot
    ORDER = %w[r o y g b v]

    attr_reader :position
    def initialize
      @position = 0
    end

    def to_next(color)
      if color == current_color
        @position += ORDER.size
      end
      @position += ORDER.rotate(@position).cycle(1).find_index(color)
    end

    def execute(program)
      program.each_char(&method(:to_next))
    end

    private

    def current_color = ORDER.rotate(@position).first
  end

  class << self
    def part_one(input)
      program = input.first
      robot = Robot.new
      robot.execute(program)
      robot.position
    end

    def part_two(input)
      raise NotImplementedError
    end
  end
end
