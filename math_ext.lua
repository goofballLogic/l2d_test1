local math_ext = {}

-- round a number (x) to a number of decimal places (dp)
function math_ext.round (x, dp)
    local k = 10 ^ dp
    if x < 0 then
        return math.ceil(x * k) / k
    else
        return math.floor(x * k) / k
    end
end

return math_ext