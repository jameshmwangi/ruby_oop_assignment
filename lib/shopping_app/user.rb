require_relative "item_manager"
require_relative "wallet"

class User
  include ItemManager

  attr_accessor :name
  attr_reader :wallet

  def initialize(name)
    @name = name
    @wallet = Wallet.new(self) # When a User instance or an instance of a class inheriting from User is created, it has a wallet with itself as the owner.
  end

end
