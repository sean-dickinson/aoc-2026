require "./02"
RSpec.describe Day02 do
  describe "Colors" do
    describe "#measure" do
      it "returns 6 for colors that are the same" do
        %w[r o y g b v].each do |color|
          expect(Day02::Colors.measure(color, color)).to eq(6)
        end
      end

      it "returns the correct distance between colors without wrapping" do
        {
          ["r", "o"] => 1,
          ["r", "y"] => 2,
          ["r", "g"] => 3,
          ["r", "b"] => 4,
          ["r", "v"] => 5
        }.each do |colors, distance|
          expect(Day02::Colors.measure(colors[0], colors[1])).to eq(distance)
        end
      end

      it "returns the correct distance between colors with wrapping" do
        {
          ["o", "r"] => 5,
          ["y", "r"] => 4,
          ["g", "r"] => 3,
          ["b", "r"] => 2,
          ["v", "r"] => 1
        }.each do |colors, distance|
          expect(Day02::Colors.measure(colors[0], colors[1])).to eq(distance)
        end
      end
    end
  end
  describe "Optimizer" do
    describe "#optimize" do
      it "optimizes the program be rearranging the given colors" do
        expect(Day02::Optimizer.new("rybryb").optimize!).to eq("rrbbyy")
        expect(Day02::Optimizer.new("vrvbvg").optimize!).to eq("rvvvbg")
      end
    end
  end

  describe "Robot" do
    it "tracks the distance as it follows a program" do
      robot = Day02::Robot.new
      expect(robot.position).to eq(0)

      robot.to_next("o")
      expect(robot.position).to eq(1)

      robot.to_next("y")
      expect(robot.position).to eq(2)

      robot.to_next("v")
      expect(robot.position).to eq(5)
    end

    it "tracks the position and distance as the sequence repeats" do
      robot = Day02::Robot.new
      expect(robot.position).to eq(0)

      robot.to_next("o")
      expect(robot.position).to eq(1)
      robot.to_next("o")
      expect(robot.position).to eq(7)
    end

    it "can follow a full program" do
      robot = Day02::Robot.new

      expect(robot.position).to eq(0)

      robot.execute("obbvb")
      expect(robot.position).to eq(16)
    end
  end

  context "part 1" do
    it "returns the correct answer for the example input" do
      examples = {
        ["roygbv"] => 11,
        ["vbgyor"] => 30,
        ["vvvvvv"] => 35
      }
      examples.each do |input, output|
        expect(Day02.part_one(input)).to eq output
      end
    end
  end

  context "part 2" do
    it "returns the correct answer for the example input" do
      examples = {
        ["vrvbvg"] => 33,
        ["groovyyoyo"] => 55,
        ["roygbvroygbvroygbv"] => 103
      }
      examples.each do |input, output|
        expect(Day02.part_two(input)).to eq output
      end
    end
  end
end
