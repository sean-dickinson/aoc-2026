require "./02"
RSpec.describe Day02 do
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
      skip "not yet implemented"
    end
  end
end
