lib/
  application.rb   # Point d’entrée, lance le jeu
  game.rb          # Gère une partie
  player.rb        # Représente un joueur
  board.rb         # Plateau
  board_case.rb    # Une case
  show.rb          # Affichage
Gemfile
README.md


---

## 🚀 Lancer le jeu
Depuis la racine du projet, exécute :

```bash
ruby lib/application.rb

Nom du joueur 1 :
Alice
Nom du joueur 2 :
Bob


   1   2   3
A    |   |   
  ---+---+---
B    |   |   
  ---+---+---
C    |   |   


   1   2   3
A  X | X | X
  ---+---+---
B    | O |   
  ---+---+---
C    |   | O


Bravo Alice, tu as gagné !
Voulez-vous rejouer ? (o/n)
