# Classe Game : gère une partie complète
class Game
  attr_accessor :players, :board, :current_player, :status

  def initialize
    # Création des joueurs
    puts "Nom du joueur 1 :"
    player1 = Player.new(gets.chomp, "X")
    puts "Nom du joueur 2 :"
    player2 = Player.new(gets.chomp, "O")

    @players = [player1, player2] # Tableau contenant les deux joueurs
    @board = Board.new            # Plateau de jeu
    @current_player = player1     # Le joueur 1 commence
    @status = "ongoing"           # Statut de la partie : ongoing, win, draw
  end

  def play
    # Boucle principale : tourne tant que la partie est en cours
    until @status != "ongoing"
      Show.display_board(@board) # Affiche le plateau
      play_turn                  # Joue un tour
      check_end                  # Vérifie si la partie est finie
      switch_player if @status == "ongoing" # Change de joueur si partie continue
    end
    Show.display_result(@status, @current_player) # Affiche le résultat final
  end

  def play_turn
    # Demande au joueur courant de choisir une case
    puts "#{@current_player.name}, choisis une case (ex: A1, B2...)"
    choice = gets.chomp.upcase

    # Vérifie si la case est valide et libre
    if @board.update_case(choice, @current_player.symbol)
      @board.turn_count += 1 # Incrémente le compteur de tours
    else
      puts "Choix invalide, réessaie."
      play_turn # Relance la demande si erreur
    end
  end

  def check_end
    # Vérifie si le joueur courant a gagné
    if @board.check_victory(@current_player.symbol)
      @status = "win"
    # Vérifie si le plateau est plein (match nul)
    elsif @board.full?
      @status = "draw"
    end
  end

  def switch_player
    # Alterne entre joueur 1 et joueur 2
    @current_player = (@current_player == @players[0]) ? @players[1] : @players[0]
  end
end
