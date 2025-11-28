function asteroids = getSplitAsteroids(asteroid)
% GETSPLITASTEROIDS Splits an asteroid into two smaller asteroids
%   [asteroid1 asteroid2] = GETSPLITASTEROIDS(asteroid)
% INPUTS:
%   asteroid - Asteroid object to split
% OUTPUTS:
%   asteroid1 - First resulting smaller Asteroid object
%   asteroid2 - Second resulting smaller Asteroid object
newSizeIndex = asteroid.sizeIndex - 1;
if newSizeIndex < 1
    error('Asteroid is already at smallest size and cannot be split further.');
end

velDirection = asteroid.velocity / norm(asteroid.velocity);
perpVelDirection = [-velDirection(2); velDirection(1)];
theta = (rand()*2-1) * (pi/12); % random angle between -15 and 15 degrees
R = [cos(theta) -sin(theta); sin(theta) cos(theta)];
splitDirection = (R * perpVelDirection);

childSpeed = norm(asteroid.velocity) * (1 + 0.2 * rand());
v1 = childSpeed * splitDirection;
v2 = -childSpeed * splitDirection;

angV1 = asteroid.angularVelocity * (1 + 0.5 * (rand()*2-1));
angV2 = -asteroid.angularVelocity * (1 + 0.5 * (rand()*2-1));

pos1 = asteroid.position + splitDirection * (asteroid.size / 4);
pos2 = asteroid.position - splitDirection * (asteroid.size / 4);

asteroid1 = Asteroid(pos1, v1, angV1, newSizeIndex, asteroid.minx, asteroid.maxx, asteroid.miny, asteroid.maxy);
asteroid2 = Asteroid(pos2, v2, angV2, newSizeIndex, asteroid.minx, asteroid.maxx, asteroid.miny, asteroid.maxy);
asteroids = [asteroid1, asteroid2];
end