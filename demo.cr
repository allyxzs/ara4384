# Command-line demo for ARA 4384 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4384"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4384.summary(lang)
puts Ara4384.privacy_note(lang)
puts
puts "== Ideas =="
Ara4384::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4384.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4384.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4384.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4384::Task.new("venue", true), Ara4384::Task.new("cake")]
guests = [Ara4384::Guest.new("Ana", 1, true), Ara4384::Guest.new("Bob", 1)]
moments = [Ara4384::Moment.new("19:00", "arrival"), Ara4384::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4384.tasks_done(tasks)}/#{tasks.size} (#{Ara4384.progress(Ara4384.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4384.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4384.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4384.budget_share(195.5, guests.size)}"
puts Ara4384.retrospective(moments, lang)
puts Ara4384.welcome("Allyson", lang)
