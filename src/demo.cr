# Command-line demo for ARA 5420 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5420"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5420.summary(lang)
puts Ara5420.privacy_note(lang)
puts
puts "== Ideas =="
Ara5420::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5420.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5420.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5420.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5420::Task.new("venue", true), Ara5420::Task.new("cake")]
guests = [Ara5420::Guest.new("Ana", 1, true), Ara5420::Guest.new("Bob", 1)]
moments = [Ara5420::Moment.new("19:00", "arrival"), Ara5420::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5420.tasks_done(tasks)}/#{tasks.size} (#{Ara5420.progress(Ara5420.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5420.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5420.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5420.budget_share(195.5, guests.size)}"
puts Ara5420.retrospective(moments, lang)
puts Ara5420.welcome("Allyson", lang)
