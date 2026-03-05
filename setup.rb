# setup.rb
# Script pour créer l'architecture du projet

require 'fileutils'

# Création du dossier principal lib
FileUtils.mkdir_p("lib")

# Liste des fichiers à créer dans lib
files_in_lib = [
  "application.rb",
  "game.rb",
  "player.rb",
  "board.rb",
  "board_case.rb",
  "show.rb"
]

# Création des fichiers dans lib
files_in_lib.each do |file|
  path = File.join("lib", file)
  FileUtils.touch(path)
  puts "✅ Fichier créé : #{path}"
end

# Création des fichiers à la racine
["Gemfile", "README.md"].each do |file|
  FileUtils.touch(file)
  puts "✅ Fichier créé : #{file}"
end

puts "🎉 Architecture du projet générée avec succès !"
