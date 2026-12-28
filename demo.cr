# Command-line demo for ARA 5571 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5571"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5571.summary(lang)
puts Ara5571.privacy_note(lang)
puts
puts "== Ideas =="
Ara5571::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5571.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5571.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5571.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5571::Task.new("venue", true), Ara5571::Task.new("cake")]
guests = [Ara5571::Guest.new("Ana", 1, true), Ara5571::Guest.new("Bob", 1)]
moments = [Ara5571::Moment.new("19:00", "arrival"), Ara5571::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5571.tasks_done(tasks)}/#{tasks.size} (#{Ara5571.progress(Ara5571.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5571.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5571.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5571.budget_share(195.5, guests.size)}"
puts Ara5571.retrospective(moments, lang)
puts Ara5571.welcome("Allyson", lang)
