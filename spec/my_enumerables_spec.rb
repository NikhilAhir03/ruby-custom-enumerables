# frozen_string_literal: true

require_relative '../lib/my_enumerables'

RSpec.describe Enumerable do
  let(:numbers) { [1, 1, 2, 3, 5, 8, 13, 21, 34] }
  let(:words) { %w[apple banana cherry] }

  describe '#my_select' do
    it 'matches #select' do
      expect(numbers.my_select(&:even?)).to eq(numbers.select(&:even?))
    end

    it 'returns an empty array when nothing matches' do
      expect(numbers.my_select { |number| number > 100 }).to eq([])
    end
  end

  describe '#my_map' do
    it 'matches #map' do
      expect(numbers.my_map { |number| number * 2 }).to eq(numbers.map { |number| number * 2 })
    end

    it 'works with a symbol turned into a block' do
      expect(words.my_map(&:upcase)).to eq(%w[APPLE BANANA CHERRY])
    end
  end

  describe '#my_all?' do
    it 'matches #all? with a block' do
      expect(numbers.my_all?(&:positive?)).to be true
      expect(numbers.my_all?(&:odd?)).to be false
    end

    it 'checks truthiness without a block' do
      expect([1, 'a', :b].my_all?).to be true
      expect([1, nil].my_all?).to be false
    end

    it 'takes a pattern' do
      expect(numbers.my_all?(Integer)).to be true
      expect(words.my_all?(/an/)).to be false
    end

    it 'is true for an empty array' do
      expect([].my_all?(&:nil?)).to be true
    end
  end

  describe '#my_any?' do
    it 'matches #any? with a block' do
      expect(numbers.my_any? { |number| number > 30 }).to be true
      expect(numbers.my_any? { |number| number > 99 }).to be false
    end

    it 'takes a pattern' do
      expect(words.my_any?(/err/)).to be true
    end

    it 'is false for an empty array' do
      expect([].my_any?).to be false
    end
  end

  describe '#my_none?' do
    it 'matches #none?' do
      expect(numbers.my_none?(&:negative?)).to be true
      expect(numbers.my_none?(&:even?)).to be false
    end

    it 'checks truthiness without a block' do
      expect([nil, false].my_none?).to be true
    end
  end

  describe '#my_count' do
    it 'counts everything without arguments' do
      expect(numbers.my_count).to eq(9)
    end

    it 'counts matches of an item' do
      expect(numbers.my_count(1)).to eq(2)
    end

    it 'counts elements the block accepts' do
      expect(numbers.my_count(&:odd?)).to eq(numbers.count(&:odd?))
    end
  end

  describe '#my_inject' do
    it 'combines with a block' do
      expect(numbers.my_inject { |sum, number| sum + number }).to eq(numbers.sum)
    end

    it 'takes a starting value' do
      expect(numbers.my_inject(100) { |sum, number| sum + number }).to eq(100 + numbers.sum)
    end

    it 'takes a symbol' do
      expect([1, 2, 3, 4].my_inject(:*)).to eq(24)
    end

    it 'takes a starting value and a symbol' do
      expect([1, 2, 3, 4].my_inject(2, :*)).to eq(48)
    end

    it 'builds a hash from a starting value' do
      lengths = words.my_inject({}) do |result, word|
        result[word] = word.length
        result
      end
      expect(lengths).to eq('apple' => 5, 'banana' => 6, 'cherry' => 6)
    end

    it 'returns nil for an empty array with no starting value' do
      expect([].my_inject(:+)).to be_nil
    end
  end

  describe 'methods without a block' do
    it 'return enumerators like the built-in methods' do
      expect(numbers.my_select).to be_an(Enumerator)
      expect(numbers.my_map).to be_an(Enumerator)
      expect(numbers.my_each_with_index).to be_an(Enumerator)
    end
  end
end
