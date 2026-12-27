# Command-line demo for ARA 5312 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5312"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5312.summary(lang)
puts Ara5312.privacy_note(lang)
puts
puts "== Ideas =="
Ara5312::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5312.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5312.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5312.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5312::Task.new("venue", true), Ara5312::Task.new("cake")]
guests = [Ara5312::Guest.new("Ana", 1, true), Ara5312::Guest.new("Bob", 1)]
moments = [Ara5312::Moment.new("19:00", "arrival"), Ara5312::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5312.tasks_done(tasks)}/#{tasks.size} (#{Ara5312.progress(Ara5312.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5312.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5312.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5312.budget_share(195.5, guests.size)}"
puts Ara5312.retrospective(moments, lang)
puts Ara5312.welcome("Allyson", lang)
