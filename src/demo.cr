# Command-line demo for ARA 5547 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5547"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5547.summary(lang)
puts Ara5547.privacy_note(lang)
puts
puts "== Ideas =="
Ara5547::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5547.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5547.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5547.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5547::Task.new("venue", true), Ara5547::Task.new("cake")]
guests = [Ara5547::Guest.new("Ana", 1, true), Ara5547::Guest.new("Bob", 1)]
moments = [Ara5547::Moment.new("19:00", "arrival"), Ara5547::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5547.tasks_done(tasks)}/#{tasks.size} (#{Ara5547.progress(Ara5547.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5547.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5547.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5547.budget_share(195.5, guests.size)}"
puts Ara5547.retrospective(moments, lang)
puts Ara5547.welcome("Allyson", lang)
