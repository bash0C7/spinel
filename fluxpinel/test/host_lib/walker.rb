require "walker_lib"

class G < Hash; end

class Pair
  def initialize(i) = @i = i

  def tag = "pair#{@i}"
end

module Walker
  def self.name = "walker"

  def self.add(a, b) = a + b

  def self.greet(who, greeting: "hello", n: 1) = ["#{greeting} #{who}"] * n

  def self.opts(**kw) = kw.inspect

  def self.each_n(n)
    i = 0
    while i < n
      yield i
      i += 1
    end
    n
  end

  def self.twice(&blk) = [blk.call(1), blk.call(2)]

  def self.keep(&blk)
    @kept = blk
    :kept
  end

  def self.fire(x) = @kept.call(x)

  def self.make_g
    g = G.new
    g[:a] = 1
    g
  end

  def self.make_pair(i) = Pair.new(i)

  def self.report = [ARGV, $0, "lit".frozen?, $LOAD_PATH.first.end_with?("test/host_lib"), WalkerLib::NAME].inspect
end

at_exit { puts "walker at_exit" }
Walker
