function [d, y, e] = ASK2(x, L)
    d = (max(x) - min(x)) / L;
    
    if mod(L, 2) == 0
        % MID-RISE CASE
        y = d * floor(x / d + 0.5);
    else
        % MID-TREAT CASE
        y = d * round(x / d);
    end

    e = x - y; % CALCULATE QUANT. ERROR
    
end
