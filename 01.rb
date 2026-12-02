module Day01
  IDList = Data.define(:ids) do
    def initialize(ids:)
      super(ids: ids.map(&:to_i))
    end

    def most_common(n)
      least_to_most_common.reverse_each.take(n)
    end

    def least_common(n)
      least_to_most_common.take(n)
    end

    private

    def least_to_most_common = ids.tally.each_pair.sort_by { |_k, v| v }.map { |k, _v| k }
  end

  class << self
    def part_one(input)
      IDList.new(ids: input).most_common(3).inject(:*)
    end

    def part_two(input)
      IDList.new(ids: input).least_common(3).inject(:*)
    end
  end
end
