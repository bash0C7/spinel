class C
  def t(*a, **k) = [a, k]
  def one(a, b: 0) = [a, b]
  def pass(*args) = t(*args)
  ruby2_keywords :pass
  def plain(*args) = t(*args)
  def args_of(*args) = args
  ruby2_keywords :args_of
  def kwonly(a: 1) = a
  def fwd(*args) = kwonly(*args)
  ruby2_keywords :fwd
  def sendit(*args) = public_send(*args)
  ruby2_keywords :sendit
  def blk(*args, &b) = t(*args, &b)
  ruby2_keywords :blk
  def self.sing(*args) = new.t(*args)
  class << self
    ruby2_keywords :sing
  end
  def withpost(*args, last) = [args, last]
  ruby2_keywords :withpost
  def kwd(*args, k: 1) = [args, k]
  ruby2_keywords :kwd
end
c = C.new
p c.pass(1, a: 2)
p c.plain(1, a: 2)
p c.pass(1, {a: 2})
p c.pass(1)
p c.fwd(a: 5)
p c.sendit(:one, 7, b: 9)
p c.blk(1, z: 2)
p C.sing(1, y: 3)
p c.withpost(1, a: 2)
p c.kwd(1, k: 2)
r = c.args_of(1, a: 2)
p r
p Hash.ruby2_keywords_hash?(r.last)
p Hash.ruby2_keywords_hash?(c.args_of(1, {a: 2}).last)
p c.t(*r)
p c.t(*r, 3)
p c.t(*r.dup)
x = r.last
p x.instance_variables
p Hash.ruby2_keywords_hash?(x.dup)
p c.pass
p (C.send(:ruby2_keywords, :pass))
p C.private_method_defined?(:ruby2_keywords), C.respond_to?(:ruby2_keywords, true)
begin
  C.send(:ruby2_keywords, :nope)
rescue NameError => e
  p e.class, e.message
end
begin; Hash.ruby2_keywords_hash?(1); rescue => e; p e.class, e.message; end
begin; Hash.ruby2_keywords_hash(nil); rescue => e; p e.class, e.message; end
h = {a: 1}
f = Hash.ruby2_keywords_hash(h)
p Hash.ruby2_keywords_hash?(f), Hash.ruby2_keywords_hash?(h), f.equal?(h), f
d = Hash.new(5); d[:x] = 1
p Hash.ruby2_keywords_hash(d).default
