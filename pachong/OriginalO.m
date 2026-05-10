function fitness = OriginalO(x, cc, bc, dc, bestWhale)
    fitness = sqrt((bc - cc).^2 / dc)/sum((x - bestWhale).^2) ; 
end