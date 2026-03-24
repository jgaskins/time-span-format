require "./spec_helper"

describe Time::Span::Format do
  span = 1.day + 2.hours + 3.minutes + 45.seconds + 123.milliseconds + 456.microseconds + 789.nanoseconds

  it "renders days" do
    span.to_s("%d").should eq "1"
    span.to_s("%dd").should eq "1d"
    span.to_s("%02d").should eq "01"
    span.to_s("%03d").should eq "001"
  end

  it "renders hours" do
    span.to_s("%h").should eq "2"
    span.to_s("%hh").should eq "2h"
    span.to_s("%02h").should eq "02"
    span.to_s("%03h").should eq "002"
  end

  it "renders minutes" do
    span.to_s("%m").should eq "3"
    span.to_s("%mm").should eq "3m"
    span.to_s("%02m").should eq "03"
    span.to_s("%03m").should eq "003"
  end

  it "renders seconds" do
    span.to_s("%s").should eq "45"
    span.to_s("%ss").should eq "45s"
    span.to_s("%02s").should eq "45"
    span.to_s("%03s").should eq "045"
  end

  it "renders seconds with milliseconds" do
    span.to_s("%s.%3N").should eq "45.123"
    span.to_s("%s.%3Ns").should eq "45.123s"
  end

  it "renders seconds with microseconds" do
    span.to_s("%s.%6N").should eq "45.123457"
    span.to_s("%s.%6Ns").should eq "45.123457s"
  end

  it "renders seconds with nanoseconds" do
    span.to_s("%s.%9N").should eq "45.123456789"
    span.to_s("%s.%9Ns").should eq "45.123456789s"
  end

  it "renders only as much of the fraction of a second that it needs without padding" do
    123.milliseconds.to_s("%9N").should eq "123"
    123.milliseconds.to_s("%09N").should eq "123000000"
  end
end
