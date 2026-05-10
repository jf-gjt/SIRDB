function fitness = O(x, average_x, cc, bc, dc, num)
    fitness = bc * cc / dc * num/ sum((x-average_x).^2); 
end