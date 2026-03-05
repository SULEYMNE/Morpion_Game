# Classe Show : gère l'affichage du plateau et du résultat
class Show
  def self.display_board(board)
    # Efface l'écran pour un affichage propre
    system("clear") || system("cls")

    # Affiche les colonnes
    puts "   1   2   3"
    ["A","B","C"].each do |row|
      line = row + " "
      (1..3).each do |col|
        # Récupère la valeur de la case correspondante
        cell = board.cases.find { |c| c.position == "#{row}#{col}" }
        line += " #{cell.value} "
        line += "|" unless col == 3
      end
      puts line
      puts "  ---+---+---" unless row == "C"
    end
  end

  def self.display_result(status, player)
    # Affiche le résultat final
    if status == "win"
      puts "Bravo #{player.name}, tu as gagné !"
    elsif status == "draw"
      puts "Match nul !"
    end
  end
end
