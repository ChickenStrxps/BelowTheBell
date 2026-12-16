local Rules = {}
function Rules.bank(count)
    if count < 3 then return count, 0 end
    return count - 3, 1
end
function Rules.air(current, submerged, elapsed)
    return math.clamp(current + (submerged and -1 or 6) * elapsed, 0, 45)
end
function Rules.audible(now, last)
    return now - last >= 8
end
return Rules
