function z = ASK3(y, L)
    R = ceil(log2(L)); % ergastirio 7
    
    % Convert the quantized values to natural binary code
    z = zeros(1, numel(y) * R); % INITIALIZE Y*R PLACES WITHIN THE VECTOR WITH 0'S
    index = 1;
    for i = 1:numel(y) %  provides the length of vector y 
        for j = 1:R % iterate each BIT
            z(index) = floor(y(i) / (2^(R-j))); %  floor required to make sure result is integer and accurate (google)
            % ^ achieve binary representation of current bit
            y(i) = y(i) - z(index) * (2^(R-j)); % update vector accordingly to compute future iterations correctly (using formula to encode
            index = index + 1; % increment index inside the loop
        end
    end
end