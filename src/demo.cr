# Command-line demo for ARA 4031 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4031"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4031.summary(lang)
puts Ara4031.privacy_note(lang)
puts
puts "== Ideas =="
Ara4031::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4031.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4031.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4031.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4031::Task.new("venue", true), Ara4031::Task.new("cake")]
guests = [Ara4031::Guest.new("Ana", 1, true), Ara4031::Guest.new("Bob", 1)]
moments = [Ara4031::Moment.new("19:00", "arrival"), Ara4031::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4031.tasks_done(tasks)}/#{tasks.size} (#{Ara4031.progress(Ara4031.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4031.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4031.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4031.budget_share(195.5, guests.size)}"
puts Ara4031.retrospective(moments, lang)
puts Ara4031.welcome("Allyson", lang)
