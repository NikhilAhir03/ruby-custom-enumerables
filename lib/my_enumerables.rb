# frozen_string_literal: true

# My own versions of common Enumerable methods. Every one of them is built on
# #my_each, so any class that defines #my_each and includes Enumerable gets
# them all. Array gets its #my_each at the bottom of this file.
module Enumerable
  def my_each_with_index
    return to_enum(:my_each_with_index) unless block_given?

    index = 0
    my_each do |element|
      yield element, index
      index += 1
    end
    self
  end

  def my_select
    return to_enum(:my_select) unless block_given?

    result = []
    my_each { |element| result << element if yield(element) }
    result
  end

  def my_map
    return to_enum(:my_map) unless block_given?

    result = []
    my_each { |element| result << yield(element) }
    result
  end

  def my_all?(*pattern, &block)
    my_each { |element| return false unless my_enum_match?(element, pattern, block) }
    true
  end

  def my_any?(*pattern, &block)
    my_each { |element| return true if my_enum_match?(element, pattern, block) }
    false
  end

  def my_none?(*pattern, &block)
    !my_any?(*pattern, &block)
  end

  def my_count(*item)
    return my_select { |element| element == item.first }.size unless item.empty?
    return my_select { |element| yield(element) }.size if block_given?

    total = 0
    my_each { total += 1 }
    total
  end

  # Works like #inject: my_inject { |sum, n| sum + n }, my_inject(10) { ... },
  # my_inject(:+) or my_inject(10, :+).
  def my_inject(*args)
    operation = args.last.is_a?(Symbol) && !block_given? ? args.pop : nil
    started = !args.empty?
    accumulator = args.first

    my_each do |element|
      unless started
        accumulator = element
        started = true
        next
      end

      accumulator = operation ? accumulator.send(operation, element) : yield(accumulator, element)
    end
    accumulator
  end

  private

  def my_enum_match?(element, pattern, block)
    return pattern.first === element unless pattern.empty? # rubocop:disable Style/CaseEquality
    return block.call(element) if block

    element
  end
end

class Array
  def my_each
    return to_enum(:my_each) unless block_given?

    index = 0
    while index < length
      yield self[index]
      index += 1
    end
    self
  end
end
