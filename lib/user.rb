class User
  attr_accessor :email, :age   # permet de lire et modifier email et age

  # Variable de classe : elle appartient à la classe et pas à une seule instance
  @@all_users = []

  # Méthode d'initialisation (constructeur)
  def initialize(email, age)
    @email = email
    @age = age
    @@all_users << self  # on ajoute chaque nouvel utilisateur dans le tableau
  end

  # Méthode de classe qui renvoie tous les utilisateurs créés
  def self.all
    return @@all_users
  end
end
