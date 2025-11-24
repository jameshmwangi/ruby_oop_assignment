# If you want to check the role of the module, please refer to the text at [https://diver.diveintocode.jp/curriculums/2360].
require "kosi"
require_relative "item"

# Including this module allows you to manipulate Item instances you own.
module ItemManager
  def items # Returns all Item instances owned by self (where self is the owner).
    Item.all.select{|item| item.owner == self }
  end

  def pick_items(number, quantity) # Returns the specified quantity of Item instances owned by self corresponding to the number.
    items = stock.find{|stock| stock[:label][:number] == number }&.dig(:items)
    return if items.nil? || items.size < quantity
    items.slice(0, quantity)
  end

  def items_list # Outputs the stock status of Item instances owned by self in a table format with columns ["Number", "Product Name", "Amount", "Quantity"].
    kosi = Kosi::Table.new({header: %w{Number ProductName Amount Quantity}}) # URL of "kosi" is listed in Gemfile
    print kosi.render(
      stock.map do |stock|
        [
          stock[:label][:number],
          stock[:label][:name],
          stock[:label][:price],
          stock[:items].size
        ]
      end
    )
  end

  private

  def stock # Returns the stock status of Item instances owned by self.
    items
      .group_by{|item| item.label } # Classify by Item instances that return the same value with Item#label.
      .map do |label_and_items|
        {
          label: {
            number: label_and_items[0][:number],
            name: label_and_items[0][:name],
            price: label_and_items[0][:price],
          },
          items: label_and_items[1], # Store the classified Item instances in this items.
        }
      end
  end

end
