# Classe Board : représente le plateau complet
class Board
  attr_accessor :cases, :turn_count

  def initialize
    # Création des 9 cases du plateau
    @cases = []
    ["A1","A2","A3","B1","B2","B3","C1","C2","C3"].each do |pos|
      @cases << BoardCase.new(pos)
    end
    @turn_count = 0 # Compteur de coups joués
  end

  def update_case(position, symbol)
    # Cherche la case correspondant à la position
    cell = @cases.find { |c| c.position == position }
    # Si la case existe et est vide, on la remplit
    if cell && cell.value == " "
      cell.value = symbol
      true
    else
      false
    end
  end

  def check_victory(symbol)
    # Combinaisons gagnantes possibles
    wins = [
      ["A1","A2","B1"], ["B1","B2","C1"], ["C1","C2","A1"], # lignes
      ["A1","B1","C1"], ["A2","B2","C2"], ["A3","B3","C3"], # colonnes
      ["A1","B2","C3"], ["A3","B2","C1"]                    # diagonales
    ]
    # Vérifie si une combinaison est remplie par le même symbole
    wins.any? do |combo|
      combo.all? { |pos| @cases.find { |c| c.position == pos }.value == symbol }
    end
  end

  def full?
    # Vérifie si 9 coups ont été joués (plateau plein)
    @turn_count == 9
  end
end
