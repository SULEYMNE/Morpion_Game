# Classe BoardCase : représente une case du plateau
class BoardCase
  attr_accessor :position, :value

  def initialize(position)
    @position = position # Position de la case (ex: "A1")
    @value = " "         # Valeur initiale : vide
  end
end
