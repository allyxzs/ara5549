# Command-line demo for ARA 5549 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5549"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5549.summary(lang)
puts Ara5549.privacy_note(lang)
puts
puts "== Ideas =="
Ara5549::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5549.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5549.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5549.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5549::Task.new("venue", true), Ara5549::Task.new("cake")]
guests = [Ara5549::Guest.new("Ana", 1, true), Ara5549::Guest.new("Bob", 1)]
moments = [Ara5549::Moment.new("19:00", "arrival"), Ara5549::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5549.tasks_done(tasks)}/#{tasks.size} (#{Ara5549.progress(Ara5549.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5549.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5549.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5549.budget_share(195.5, guests.size)}"
puts Ara5549.retrospective(moments, lang)
puts Ara5549.welcome("Allyson", lang)
