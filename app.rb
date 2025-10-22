require 'bundler'
Bundler.require

require_relative 'lib/user'

# Créons quelques utilisateurs
julie = User.new("julie@email.com", 32)
pierre = User.new("pierre@email.com", 45)
amina = User.new("amina@email.com", 29)

# Affichons tous les utilisateurs
puts "Liste de tous les utilisateurs :"
User.all.each do |user|
  puts "Email : #{user.email}, Âge : #{user.age} ans"
end

# app.rb

require 'time'
require 'date'

# =========================
# Classe User
# =========================
class User
  attr_accessor :email, :age
  @@users = []

  def initialize(email, age)
    @email = email
    @age = age
    @@users << self
  end

  def self.all
    @@users
  end

  def self.find_by_email(email)
    @@users.find { |user| user.email == email }
  end
end

# =========================
# Classe Event
# =========================
class Event
  attr_accessor :start_date, :duration, :title, :attendees

  def initialize(start_date, duration = 0, title = "", attendees = [])
    @start_date = start_date.is_a?(Time) ? start_date : Time.parse(start_date)
    @duration = duration
    @title = title
    @attendees = attendees
  end

  # Décaler l'événement de 24h
  def postpone_24h
    @start_date += 24 * 3600
  end

  # Date de fin
  def end_date
    @start_date + (@duration * 60)
  end

  # Événement passé ?
  def is_past?
    @start_date < Time.now
  end

  # Événement futur ?
  def is_future?
    !is_past?
  end

  # Événement dans moins de 30 minutes ?
  def is_soon?
    t = Time.now
    (@start_date - t) > 0 && (@start_date - t) <= 1800
  end

  # Affichage joli
  def to_s
    puts ">Titre : #{@title}"
    puts ">Date de début : #{@start_date.strftime("%Y-%m-%d %H:%M")}"
    puts ">Durée : #{@duration} minutes"
    puts ">Invités : #{@attendees.join(", ")}"
  end
end

# =========================
# Classe DateParser
# =========================
class DateParser
  MONTHS = {
    "janvier"   => 1,
    "février"   => 2,
    "mars"      => 3,
    "avril"     => 4,
    "mai"       => 5,
    "juin"      => 6,
    "juillet"   => 7,
    "août"      => 8,
    "septembre" => 9,
    "octobre"   => 10,
    "novembre"  => 11,
    "décembre"  => 12
  }

  def self.parse(str)
    str = str.downcase.strip
    if str =~ /le (\d{1,2}) (\w+) à (\d{1,2}) h(?: (\d{1,2}))?/
      day   = $1.to_i
      month = MONTHS[$2]
      hour  = $3.to_i
      min   = $4 ? $4.to_i : 0
      year  = Time.now.year
      Time.new(year, month, day, hour, min)
    else
      raise "Format de date non reconnu : #{str}"
    end
  end
end

# =========================
# Classe EventCreator
# =========================
class EventCreator
  def self.create_event
    puts "Salut, tu veux créer un événement ? Cool !"

    print "Quel est le nom de l'événement ? "
    title = gets.chomp

   print "Quand aura-t-il lieu ? (ex: 'le 14 octobre à 15 h 30') "
loop do
  start_date_str = gets.chomp
  begin
    start_date = DateParser.parse(start_date_str)
    break
  rescue
    puts "Format non reconnu ! Essaie : 'le 14 octobre à 15 h 30'"
  end
end

    print "Combien de temps va-t-il durer (en minutes) ? "
    duration = gets.chomp.to_i

    print "Qui va participer ? Balance leurs e-mails (séparés par ; ) "
    attendees = gets.chomp.split(";").map(&:strip)

    event = Event.new(start_date, duration, title, attendees)
    puts "\nSuper, c'est noté, ton événement a été créé !"
    event.to_s

    event
  end
end

# =========================
# Classe CalendarDisplayer
# =========================
class CalendarDisplayer
  def initialize(events, month, year)
    @events = events
    @month = month
    @year = year
  end

  def display
    first_day = Date.new(@year, @month, 1)
    last_day = Date.new(@year, @month, -1)
    puts "\nCalendrier pour #{@month}/#{@year}\n\n"

    # Affiche les jours de la semaine
    print "|"
    %w[Lun Mar Mer Jeu Ven Sam Dim].each { |d| print " #{d} |" }
    puts "\n"

    # Affichage des cases par jour
    day_cursor = first_day
    while day_cursor <= last_day
      print "|"
      7.times do
        if day_cursor > last_day
          print "         |"
        else
          events_count = @events.count { |e| e.start_date.to_date == day_cursor }
          print events_count > 0 ? " #{events_count} events |" : "         |"
        end
        day_cursor += 1
      end
      puts "\n"
    end
  end
end

# =========================
# Exécution principale
# =========================
users = []
events = []

# Création de quelques utilisateurs
users << User.new("julie@julie.com", 35)
users << User.new("jean@jean.com", 23)
users << User.new("claude@claude.com", 75)

# Création interactive d'événements
3.times do
  events << EventCreator.create_event
end

# Affichage calendrier pour le mois en cours
today = Date.today
calendar = CalendarDisplayer.new(events, today.month, today.year)
calendar.display
