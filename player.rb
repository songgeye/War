# frozen_string_literal: true

class Player
  def initialize(name)
    @name = name
    @cards = []
  end

  def getcard(card)
    @cards.push(card)
  end

  def draw()
    @cards.shift
  end

  def robcards(field)
    @cards.concat(field)
    field.clear
    puts "robcards後の手札枚数: #{@cards.length}"  # ← 追加
  end

  attr_reader :name, :cards
end