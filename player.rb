# frozen_string_literal: true

class Player
  # プレイヤーを初期化
  def initialize(name)
    @name = name
    @cards = []
  end

  # 手札にカードを1枚追加
  def getcard(card)
    @cards.push(card)
  end

  # 手札の先頭からカードを1枚取り出す
  def draw()
    @cards.shift
  end

  # フィールドのカードを手札に追加
  def robcards(field)
    @cards.concat(field.dup.shuffle)
  end

  attr_reader :name, :cards
end