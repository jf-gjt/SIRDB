function result = Imp(d)
    if d > 0.7 && d <= 1
        result = -1;
    elseif d > 0.3 && d <= 0.7
        result = 0;
    elseif  d >= 0 && d <= 0.3
        result = 1;
end