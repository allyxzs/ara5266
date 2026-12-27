require "spec"
require "../src/ara5266"

describe Ara5266 do
  it "identifies itself in three languages" do
    Ara5266.summary("en").should contain("ARA 5266")
    Ara5266.summary("pt").should contain("ARA 5266")
    Ara5266.summary("es").should contain("ARA 5266")
  end

  it "has ideas in EN, PT and ES" do
    Ara5266::IDEAS.size.should eq(4)
    Ara5266::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5266.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5266::Task.new("a", true), Ara5266::Task.new("b")]
    Ara5266.tasks_done(tasks).should eq(1)
    guests = [Ara5266::Guest.new("Ana", 1, true), Ara5266::Guest.new("Bob", 2)]
    Ara5266.confirmed_count(guests).should eq(1)
    Ara5266.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5266.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5266::Moment.new("20:00", "toast"), Ara5266::Moment.new("19:00", "arrival")]
    Ara5266.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5266.search_ideas("", "en").size.should eq(4)
    Ara5266.privacy_note("en").should contain("device")
    Ara5266.privacy_note("pt").should contain("aparelho")
    Ara5266.privacy_note("es").should contain("dispositivo")
  end
end
