require "./01"
RSpec.describe Day01 do
  describe "IDList" do
    describe "creation" do
      it "is created with a list of ids" do
        list = Day01::IDList.new(ids: [57, 57, 55])

        expect(list).to be_a(Day01::IDList)
        expect(list.ids.size).to eq(3)
      end

      it "can be created from a list strings" do
        list = Day01::IDList.new(ids: %w[57 57 55])

        expect(list).to be_a(Day01::IDList)
        expect(list.ids.size).to eq(3)
        expect(list.ids.first).to eq(57)
      end
    end

    describe "#most_common(n)" do
      it "gives the most common IDs" do
        list = Day01::IDList.new(ids: [1, 2, 1, 1, 2, 3, 4, 5, 6])

        expect(list.most_common(1)).to eq([1])
        expect(list.most_common(2)).to match_array([1, 2])
      end
    end
    describe "#least_common(n)" do
      it "gives the least common IDs" do
        list = Day01::IDList.new(ids: [1, 1, 1, 1, 2, 2, 2, 3, 3, 4])

        expect(list.least_common(1)).to eq([4])
        expect(list.least_common(2)).to match_array([3, 4])
      end
    end
  end

  context "part 1" do
    it "returns the correct answer for the example input" do
      input = File.readlines("spec/test_inputs/01.txt", chomp: true)
      expect(Day01.part_one(input)).to eq 186276
    end
  end

  context "part 2" do
    it "returns the correct answer for the example input" do
      input = File.readlines("spec/test_inputs/01.txt", chomp: true)
      expect(Day01.part_two(input)).to eq 193050
    end
  end
end
