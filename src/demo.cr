# Command-line demo for ARA 4468 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4468"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4468.summary(lang)
puts Ara4468.privacy_note(lang)
puts
puts "== Ideas =="
Ara4468::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4468.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4468.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4468.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4468::Task.new("venue", true), Ara4468::Task.new("cake")]
guests = [Ara4468::Guest.new("Ana", 1, true), Ara4468::Guest.new("Bob", 1)]
moments = [Ara4468::Moment.new("19:00", "arrival"), Ara4468::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4468.tasks_done(tasks)}/#{tasks.size} (#{Ara4468.progress(Ara4468.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4468.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4468.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4468.budget_share(195.5, guests.size)}"
puts Ara4468.retrospective(moments, lang)
puts Ara4468.welcome("Allyson", lang)
