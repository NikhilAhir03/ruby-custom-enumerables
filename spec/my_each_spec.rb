# frozen_string_literal: true

require_relative '../lib/my_enumerables'

RSpec.describe Array do
  subject(:numbers) { [1, 1, 2, 3, 5, 8, 13, 21, 34] }

  describe '#my_each' do
    it 'yields every element in order, like #each' do
      seen = []
      numbers.my_each { |number| seen << number }
      expect(seen).to eq(numbers)
    end

    it 'returns the original array' do
      expect(numbers.my_each { |_number| nil }).to equal(numbers)
    end

    it 'returns an enumerator without a block' do
      expect(numbers.my_each).to be_an(Enumerator)
    end
  end

  describe '#my_each_with_index' do
    it 'yields each element with its index' do
      pairs = []
      numbers.my_each_with_index { |number, index| pairs << [number, index] }
      expect(pairs).to eq(numbers.each_with_index.to_a)
    end

    it 'returns the original array' do
      expect(numbers.my_each_with_index { |_number, _index| nil }).to equal(numbers)
    end
  end
end
