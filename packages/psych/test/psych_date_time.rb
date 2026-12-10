require "psych"
require "date"

def show(v)
  case v
  when Date then "Date #{v}"
  when Time then "Time #{v} #{v.utc_offset} #{v.nsec}"
  when Array then "[" + v.map { |e| show(e) }.join(", ") + "]"
  when Hash then "{" + v.map { |k, e| "#{show(k)} => #{show(e)}" }.join(", ") + "}"
  else v.inspect
  end
end

def try
  puts show(yield)
rescue Psych::Exception, ArgumentError => e
  puts "#{e.class}: #{e.message}"
end

try { Psych.safe_load("a: 2024-01-02", permitted_classes: [Date]) }
try { Psych.safe_load("a: 2024-01-02", permitted_classes: ["Date"]) }
try { Psych.safe_load("a: 2024-1-2") }
try { Psych.safe_load("a: 2024-01-02") }
try { Psych.load("a: 2024-01-02") }
try { Psych.load("a: 2024-01-02", permitted_classes: [Date]) }
try { Psych.safe_load("a: 2024-02-30") }
try { Psych.safe_load("a: 2024-02-30", permitted_classes: [Date]) }
try { Psych.safe_load("a: 2024-02-29\nb: 2023-02-29", permitted_classes: [Date]) }
try { Psych.safe_load("a: 2024-13-01", permitted_classes: [Date]) }
try { Psych.safe_load("a: '2024-01-02'", permitted_classes: [Date]) }
try { Psych.safe_load("[2024-01-02, 2024-12-31, x]", permitted_classes: [Date]) }
try { Psych.safe_load("2024-01-02: x", permitted_classes: [Date]) }
try { Psych.safe_load("a: !!timestamp 2024-01-02", permitted_classes: [Date]) }
try { Psych.unsafe_load("a: 2024-01-02\nb: [2001-01-01]") }
try { Psych.safe_load("a: &x 2024-01-02\nb: *x", permitted_classes: [Date], aliases: true) }
puts Psych.safe_load("a: 2024-01-02\nb: 2024-01-02", permitted_classes: [Date]).values.uniq.size
puts Psych.safe_load("a: 2024-01-02", permitted_classes: [Date])["a"] == Date.new(2024, 1, 2)

try { Psych.safe_load("t: 2001-12-14t21:59:43.10-05:00", permitted_classes: [Time]) }
try { Psych.safe_load("t: 2001-12-14 21:59:43.1234567 +9", permitted_classes: [Time]) }
try { Psych.safe_load("t: 2001-12-14T21:59:43Z", permitted_classes: [Time]) }
try { Psych.safe_load("t: 2001-12-14 21:59:43.5 Z", permitted_classes: [Time]) }
try { Psych.safe_load("t: 2001-12-14 21:59:43 +05:30", permitted_classes: [Time]) }
try { Psych.safe_load("t: 2001-12-14 21:59:43 -0330", permitted_classes: [Time]) }
try { Psych.safe_load("t: 2001-12-14 21:59:43", permitted_classes: [Time])["t"].then { |t| [t.to_i, t.nsec] } }
try { Psych.safe_load("t: 2001-12-14 21:59:43.25", permitted_classes: [Time])["t"].then { |t| [t.to_i, t.nsec] } }
try { Psych.safe_load("t: 2001-12-14 21:59:43") }
try { Psych.safe_load("t: 2001-12-14 21:59:43", permitted_classes: [Date]) }
try { Psych.safe_load("t: 2001-12-14", permitted_classes: [Time]) }
try { Psych.safe_load("t: 2024-13-45 10:00:00", permitted_classes: [Time]) }
try { Psych.safe_load("t: 2024-13-45 10:00:00") }
try { Psych.safe_load("t: 2001-12-14 21:59:43.", permitted_classes: [Time])["t"].then { |t| [t.class, t.to_i, t.nsec] } }
try { Psych.safe_load("t: '2001-12-14 21:59:43'", permitted_classes: [Time]) }
try { Psych.unsafe_load("t: 2001-12-14 21:59:43Z") }
try { Psych.safe_load("[2001-12-14 21:59:43Z, 2001-12-14]", permitted_classes: [Time, Date]) }
