# Command-line demo for ARA 4143 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4143"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4143.summary(lang)
puts Ara4143.privacy_note(lang)
puts
puts "== Ideas =="
Ara4143::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4143.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4143.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4143.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4143::Task.new("venue", true), Ara4143::Task.new("cake")]
guests = [Ara4143::Guest.new("Ana", 1, true), Ara4143::Guest.new("Bob", 1)]
moments = [Ara4143::Moment.new("19:00", "arrival"), Ara4143::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4143.tasks_done(tasks)}/#{tasks.size} (#{Ara4143.progress(Ara4143.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4143.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4143.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4143.budget_share(195.5, guests.size)}"
puts Ara4143.retrospective(moments, lang)
puts Ara4143.welcome("Allyson", lang)
