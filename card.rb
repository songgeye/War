# frozen_string_literal: true

class Card
  # カードを初期化
  def initialize(suit, rank)
    @suit = suit
    @rank = rank
  end

  # カードの強さを数値で返却
  def strength
    case rank
    when 0
      14
    else
      rank + 1
    end
  end

  # カードに変換
  def to_s
    suit_name = case suit
    when "s" then "スペード"
                when "d" then "ダイヤ"
                when "h" then "ハート"
                when "c" then "クラブ"
                end
    rank_name = case rank
    when 0 then "A"
                when 1..9 then (rank + 1).to_s
                when 10 then "J"
                when 11 then "Q"
                when 12 then "K"
                end
    "#{suit_name}の#{rank_name}"
  end

  attr_reader :suit, :rank
end
