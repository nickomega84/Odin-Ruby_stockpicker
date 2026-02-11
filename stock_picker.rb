prices = [10, 7, 5, 8, 11, 9, 20]



def stock_picker(prices)
    min_price = prices[0]
    min_day = 0
    max_profit = 0
    best_days = []

    prices.each_with_index do |price, day|
        if price - min_price > max_profit
            max_profit = price - min_price
            best_days = [min_day, day]
        end
        if price < min_price
            min_price = price
            min_day = day
        end
    end 
       
    best_days
end

puts stock_picker(prices).inspect
