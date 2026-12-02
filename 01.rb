module Day01

  IDList = Data.define(:ids) do

    def initialize(ids:)
      super(ids: ids.map(&:to_i))
    end
    def most_common(n)
      ids.tally.each_pair.sort_by {|_k, v| v}.reverse_each.take(n).map {|k,_v| k}
    end
  end

  class << self
    def part_one(input)
      IDList.new(ids: input).most_common(3).inject(:*)
    end

    def part_two(input)
      raise NotImplementedError
    end
  end
end
