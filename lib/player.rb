# Classe Player : représente un joueur
class Player
  attr_accessor :name, :symbol

  def initialize(name, symbol)
    @name = name     # Nom du joueur
    @symbol = symbol # Symbole du joueur ("X" ou "O")
  end
end
