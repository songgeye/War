require_relative 'card'
require_relative 'carddeck'
require_relative 'player'
require_relative 'game'

player1 = Player.new("プレイヤー1")
player2 = Player.new("プレイヤー2")
game = Game.new([player1, player2])
puts "戦争を開始します。"
puts "カードが配られました。"
game.war
puts "戦争を終了します。"