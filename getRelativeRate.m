function relativeRate = getRelativeRate(n, maxAsteroids)
% Returns the relative rate of asteroid production
% relativeRate = getRelativeRate(n)
% n = 0 -> 1
% INPUTS:
%   n: number of asteroids currently on screen
%   maxAsteroids: maximum number of asteroids allowed on screen
% OUTPUTS:
%   relativeRate: multiplier for base asteroid spawn rate
relativeRate = exp(-n/maxAsteroids);
end