require_relative "item_manager"
require_relative "ownable"

class Cart
  include ItemManager
  include Ownable

  def initialize(owner)
    self.owner = owner
    @items = []
  end

  def items
    # Since we want to treat items for Cart as its own @items, we override the items method of ItemManager.
    # When a Cart instance holds Item instances, it just stores them in its own @items (Cart#add) without transferring owner authority.
    @items
  end

  def add(item)
    @items << item
  end

  def total_amount
    @items.sum(&:price)
  end

  def check_out
    # 1. Check if the owner has enough money
    if owner.wallet.balance < total_amount
      puts "❌ Insufficient funds! You need #{total_amount} but only have #{owner.wallet.balance}."
      return
    end
    
    # 2. Complete the transaction:
    
    # A. Deduct the total amount from the cart owner's wallet
    owner.wallet.withdraw(total_amount)
    
    # B. Transfer each item's price to its current seller/owner and transfer item ownership to the cart owner
    @items.each do |item|
      # Transfer the payment to the item's current owner/seller
      item.owner.wallet.deposit(item.price)
      
      # Transfer the ownership of the item to the cart owner
      item.owner = owner
    end
    
    # C. Empty the cart after successful checkout
    @items = []
  end
end