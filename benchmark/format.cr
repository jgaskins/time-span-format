require "benchmark"
require "../src/time-span-format"

span = 1.hour + 2.minutes + 3.seconds
io = IO::Memory.new(1024)

Benchmark.ips do |x|
  x.report %{to_s("%02h:%02m:%02s")} do
    span.to_s("%02h:%02m:%02s")
  end
  x.report %{to_s("%02h:%02m:%02s", io)} do
    span.to_s("%02h:%02m:%02s", io.rewind)
  end
end
