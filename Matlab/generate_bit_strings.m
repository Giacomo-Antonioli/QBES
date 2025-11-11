function full_bit_strings = generate_bit_strings(total_bits, n)
%GENERATE_BIT_STRINGS Generate bit strings of given length with all combinations in last n bits
%
% full_bit_strings = generate_bit_strings(total_bits, n)
%
% INPUTS:
%   total_bits - total length of each bit string
%   n          - number of bits at the end to cover all combinations
%
% OUTPUT:
%   full_bit_strings - matrix of size (2^n) x total_bits, each row is a bit string

if n > total_bits
    error('n cannot be larger than total_bits');
end

% Number of rows = 2^n
num_combinations = 2^n;

% Generate all possible combinations for the last n bits
last_bits = dec2bin(0:num_combinations-1) - '0';

% Initialize full bit strings with zeros
full_bit_strings = zeros(num_combinations, total_bits);

% Fill in the last n bits
full_bit_strings(:, end-n+1:end) = last_bits;

end
