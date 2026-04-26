# frozen_string_literal: true

class Carddeck
  # 52枚のカードデッキを初期化
  def initialize()
    @carddeck = []
    for s in ["s", "d", "h", "c"]
      for r in 0...13
        card = Card.new(s, r)
        @carddeck.push(card)
      end
    end
  end

  # デッキをシャッフル
  def shuffle()
    @carddeck.shuffle!
  end

  # デッキの先頭からカードを1枚取り出す
  def deal()
    @carddeck.shift
  end

  attr_reader :carddeck
end