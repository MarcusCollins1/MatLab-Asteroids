function output = getRandomElement(array)
%Returns random element from 1D array
%output = getRandomElement(array)
idx = randi([1 length(array)]);
output = array(idx);
end