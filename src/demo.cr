# Command-line demo for ARA 4139 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4139"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4139.summary(lang)
puts Ara4139.privacy_note(lang)
puts
puts "== Ideas =="
Ara4139::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4139.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4139.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4139.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4139::Task.new("venue", true), Ara4139::Task.new("cake")]
guests = [Ara4139::Guest.new("Ana", 1, true), Ara4139::Guest.new("Bob", 1)]
moments = [Ara4139::Moment.new("19:00", "arrival"), Ara4139::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4139.tasks_done(tasks)}/#{tasks.size} (#{Ara4139.progress(Ara4139.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4139.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4139.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4139.budget_share(195.5, guests.size)}"
puts Ara4139.retrospective(moments, lang)
puts Ara4139.welcome("Allyson", lang)
