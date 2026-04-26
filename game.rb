# frozen_string_literal: true

class Game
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
    puts "初期手札 プレイヤー1: #{@players[0].cards.length}枚"
    puts "初期手札 プレイヤー2: #{@players[1].cards.length}枚"
  end

  def war
    loop do
      field = []
      puts "戦争！"
      @players.each do |player|
        card = player.draw
        field.push(card)
        puts "#{player.name}のカードは#{card}です。"
      end
      if field[0].strength > field[1].strength
        puts "field の枚数: #{field.length}"  # ← 追加
        puts "#{@players[0].name} が勝ちました"
        @players[0].robcards(field)
        puts "プレイヤー1の手札枚数: #{@players[0].cards.length}"  # ← 追加
        puts "プレイヤー2の手札枚数: #{@players[1].cards.length}"  # ← 追加
      elsif field[0].strength < field[1].strength
        puts "field の枚数: #{field.length}"  # ← 追加
        puts "#{@players[1].name} が勝ちました"
        @players[1].robcards(field)
        puts "プレイヤー1の手札枚数: #{@players[0].cards.length}"  # ← 追加
        puts "プレイヤー2の手札枚数: #{@players[1].cards.length}"  # ← 追加
      else
        puts "引き分けです。"
      end
      empty_player = @players.find { |player| player.cards.length == 0 }
      if empty_player
        puts "#{empty_player.name}の手札がなくなりました。"
        @players.each do |player|          # ← ここに移動
          print "#{player.name}の手札の枚数は#{player.cards.length}枚です。"
        end
        puts ""
        break
      end
    end
  end
end