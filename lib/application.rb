# lib/application.rb
# Classe Application : point d'entrée du programme

# On charge les autres classes nécessaires
require_relative "game"
require_relative "player"
require_relative "board"
require_relative "board_case"
require_relative "show"

class Application
  def start
    # Boucle infinie : on rejoue tant que les joueurs veulent continuer
    loop do
      game = Game.new   # On instancie une nouvelle partie
      game.play         # On lance la partie

      # À la fin, on demande si les joueurs veulent rejouer
      puts "Voulez-vous rejouer ? (o/n)"
      answer = gets.chomp.downcase
      break if answer != "o" # Si réponse différente de "o", on sort de la boucle
    end
  end
end

# Lancement direct depuis application.rb
Application.new.start
