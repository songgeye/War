class Carddeck
  def initialize()
    @carddeck = []
    for s in ["s", "d", "h", "c"]
      for r in 0...13
        card = Card.new(s, r)
        @carddeck.push(card)
      end
    end
  end

  def shuffle()
    @carddeck.shuffle!
  end

  def deal()
    @carddeck.shift
  end

  attr_reader :carddeck
end