function asteroidShape = randomAsteroidShape()
% Generates a random asteroid shape with between 5 and 20 vertices of roughly unit radius
% asteroidShape = randomAsteroidShape()
numPoints = randi([5,20]);
angles = linspace(0, 2*pi, numPoints + 1);
angles(end) = []; % remove last point to avoid duplication of first point
r = 0.8 + 0.4 * rand(1, numPoints); % random radius between 0.8 and 1.2
asteroidShape = [r .* cos(angles); r .* sin(angles)];
end