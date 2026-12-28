require "spec"
require "../src/ara5549"

describe Ara5549 do
  it "identifies itself in three languages" do
    Ara5549.summary("en").should contain("ARA 5549")
    Ara5549.summary("pt").should contain("ARA 5549")
    Ara5549.summary("es").should contain("ARA 5549")
  end

  it "has ideas in EN, PT and ES" do
    Ara5549::IDEAS.size.should eq(4)
    Ara5549::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5549.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5549::Task.new("a", true), Ara5549::Task.new("b")]
    Ara5549.tasks_done(tasks).should eq(1)
    guests = [Ara5549::Guest.new("Ana", 1, true), Ara5549::Guest.new("Bob", 2)]
    Ara5549.confirmed_count(guests).should eq(1)
    Ara5549.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5549.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5549::Moment.new("20:00", "toast"), Ara5549::Moment.new("19:00", "arrival")]
    Ara5549.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5549.search_ideas("", "en").size.should eq(4)
    Ara5549.privacy_note("en").should contain("device")
    Ara5549.privacy_note("pt").should contain("aparelho")
    Ara5549.privacy_note("es").should contain("dispositivo")
  end
end
