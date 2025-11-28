function asteroid = getAsteroid(minx, maxx, miny, maxy)
% Creates an asteroid at a random edge of the screen with random velocity
% asteroid = getAsteroid(minx, maxx, miny, maxy)
% INPUTS:
%   minx, maxx, miny, maxy: screen boundaries
% OUTPUTS:
%   asteroid: Asteroid object


% Random edge
edge = randi([1,4]);
switch edge
    case 1 % left
        newAsteroidPos = [minx; miny + (maxy - miny) * rand()];
        newAsteroidVel = [0.5 + rand()*2.5 ; getRandomElement([-1 1]) * (0.5 + rand()*2.5)];
    case 2 % right
        newAsteroidPos = [maxx; miny + (maxy - miny) * rand()];
        newAsteroidVel = [-0.5 - rand()*2.5 ; getRandomElement([-1 1]) * (0.5 + rand()*2.5)];
    case 3 % bottom
        newAsteroidPos = [minx + (maxx - minx) * rand(); miny];
        newAsteroidVel = [getRandomElement([-1 1]) * (0.5 + rand()*2.5) ; 0.5 + rand()*2.5];
    case 4 % top
        newAsteroidPos = [minx + (maxx - minx) * rand(); maxy];
        newAsteroidVel = [getRandomElement([-1 1]) * (0.5 + rand()*2.5) ; -0.5 - rand()*2.5];
end
newAsteroidAngularVel = rand() * 2 *pi; % radians per second
newAsteroidSizeIndex = randi([1,3]);
asteroid = Asteroid(newAsteroidPos, newAsteroidVel, newAsteroidAngularVel, newAsteroidSizeIndex, minx, maxx, miny, maxy);
end