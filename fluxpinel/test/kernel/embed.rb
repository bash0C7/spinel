require_relative "../../kernel/fluxpinel"

module FxEmbed
  class Hold
    attr_accessor :walker

    def initialize
      @objs = {}
    end

    def put(i, o) = @objs[i] = o

    def get(i) = @objs[i]
  end

  HOLD = Hold.new

  #: (Integer) -> Integer
  def self.start(_n)
    HOLD.walker = Fluxpinel.load("test/host_lib/walker.rb")
    puts Fluxpinel.call(HOLD.walker, "report", [])
    0
  end

  #: (Integer) -> Integer
  def self.positional(n)
    puts Fluxpinel.call(HOLD.walker, "add", [n, 2])
    0
  end

  #: (Integer) -> Integer
  def self.keywords(n)
    puts Fluxpinel.call_kw(HOLD.walker, "greet", ["x"], { greeting: "hi", n: n }, nil).inspect
    puts Fluxpinel.call_kw(HOLD.walker, "greet", ["y"], nil, nil).inspect
    puts Fluxpinel.call_kw(HOLD.walker, "opts", [], { a: 1, b: "two" }, nil)
    0
  end

  #: (Integer) -> Integer
  def self.blocks(n)
    pr = proc { |i| puts "yield #{i}"; i * 2 }
    puts Fluxpinel.call_kw(HOLD.walker, "each_n", [n], nil, pr)
    puts Fluxpinel.call_kw(HOLD.walker, "twice", [], nil, pr).inspect
    Fluxpinel.call_kw(HOLD.walker, "keep", [], nil, pr)
    GC.start
    puts Fluxpinel.call(HOLD.walker, "fire", [21])
    0
  end

  #: (Integer) -> Integer
  def self.hash_subclass(_n)
    v = Fluxpinel.call(HOLD.walker, "make_g", [])
    r = case v
        when Hash then "Hash"
        else "other"
        end
    puts "case: #{r}"
    puts "is_a: #{v.is_a?(Hash)}"
    cls = Fluxpinel.call(v, "class", [])
    puts "class: #{Fluxpinel.call(cls, 'name', [])}"
    0
  end

  #: (Integer) -> Integer
  def self.keep(i)
    HOLD.put(i, Fluxpinel.call(HOLD.walker, "make_pair", [i]))
    0
  end

  #: (Integer) -> Integer
  def self.churn(_n)
    junk = []
    i = 0
    while i < 20000
      junk << "junk#{i}"
      junk = [] if junk.size > 500
      i += 1
    end
    GC.start
    0
  end

  #: (Integer) -> Integer
  def self.use(i)
    puts Fluxpinel.call(HOLD.get(i), "tag", [])
    0
  end
end
