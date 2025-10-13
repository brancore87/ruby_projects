def stock_picker(prices)
  # Initialize variables to track best profit and corresponding days
  best_profit = 0
  best_days = [0, 0]

  # Iterate over all pairs of days
  prices.each_with_index do |buy_price, buy_day|
    (buy_day + 1...prices.length).each do |sell_day|
      sell_price = prices[sell_day]
      profit = sell_price - buy_price
      if profit > best_profit
        best_profit = profit
        best_days = [buy_day, sell_day]
      end
    end
  end

  best_days
end

# Example usage:
p stock_picker([17,3,6,9,15,8,6,1,10])
# Output: [1, 4]

  

