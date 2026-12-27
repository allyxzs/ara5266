# Command-line demo for ARA 5266 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5266"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5266.summary(lang)
puts Ara5266.privacy_note(lang)
puts
puts "== Ideas =="
Ara5266::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5266.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5266.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5266.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5266::Task.new("venue", true), Ara5266::Task.new("cake")]
guests = [Ara5266::Guest.new("Ana", 1, true), Ara5266::Guest.new("Bob", 1)]
moments = [Ara5266::Moment.new("19:00", "arrival"), Ara5266::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5266.tasks_done(tasks)}/#{tasks.size} (#{Ara5266.progress(Ara5266.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5266.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5266.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5266.budget_share(195.5, guests.size)}"
puts Ara5266.retrospective(moments, lang)
puts Ara5266.welcome("Allyson", lang)
