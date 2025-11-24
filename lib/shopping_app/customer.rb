require_relative "user"
require_relative "cart"

class Customer < User
  attr_reader :cart

  def initialize(name)
    super(name) # If you want to check the role of super, please refer to the text at [https://diver.diveintocode.jp/curriculums/2360].
    @cart = Cart.new(self) # When a Customer instance is created, it has a cart with itself as the owner.
  end

end
