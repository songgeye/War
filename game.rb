# frozen_string_literal: true

class Game
  # ゲームを初期化してカードを配布
  def initialize(players)
    @players = players
    @deck = Carddeck.new
    @deck.shuffle
    26.times do
      @players.each do |player|
        card = @deck.deal
        player.getcard(card)
      end
    end
  end

  # ゲームを進行
  def war
    field = []
    count = 0
    loop do
      puts "戦争！"
      played = []
      @players.each do |player|
        card = player.draw
        field.push(card)
        played.push(card)
        puts "#{player.name}のカードは#{card}です。"
      end
      if played[0].strength > played[1].strength
        puts "#{@players[0].name} が勝ちました"
        @players[0].robcards(field)
        field = []
      elsif played[0].strength < played[1].strength
        puts "#{@players[1].name} が勝ちました"
        @players[1].robcards(field)
        field = []
      else
        puts "引き分けです。"
      end
      empty_player = @players.find { |player| player.cards.length == 0 }
      if empty_player
        puts "#{empty_player.name}の手札がなくなりました。"
        @players.each do |player|
          print "#{player.name}の手札の枚数は#{player.cards.length}枚です。"
        end
        puts ""
        ranked = @players.sort_by { |player| -player.cards.length }
        result = ranked.each_with_index.map { |player, index| "#{player.name}が#{index + 1}位" }
        puts result.join("、") + "です。"
        break
      end
      count += 1
      if count > 1000
        puts "ゲームが長引いたので終了します。"
        break
      end
    end
  end
end