% Script to play the game Asteroids
% Author: Marcus Collins

% Clear the workspace and command window
clear variables
clc
close all; % close any open figures

fig = figure(WindowKeyPressFcn=@keyDown, WindowKeyReleaseFcn=@keyUp);
fig.Name = 'Asteroids';
fig.WindowState = 'maximized';
ax = axes(fig);
ax.Color = [0 0 0];
axis square
keys = initInput(fig);

minx = -10; maxx = 10; miny = -10; maxy = 10;


targetFPS = 50;
dt = 1/targetFPS;

asteroidSpawnRate = 2; % asteroids per second
asteroids = Asteroid.empty; % array of Asteroid objects
maxAsteroids = 7;

gameRunning = true;
player = Player([0;0], minx, maxx, miny, maxy);


while gameRunning && ishandle(fig)
    tFrame = tic;
    cla(ax) % clear axes
    
    keys = updateInput(fig); % read current keys state

    % Spawn new asteroid
    if (rand() < asteroidSpawnRate * getRelativeRate(length(asteroids), maxAsteroids) * dt) && (length(asteroids) < maxAsteroids)
        asteroids(end+1) = getAsteroid(minx, maxx, miny, maxy); %#ok<SAGROW>
    end

    % Remove/split destroyed asteroids
    newAsteroids = Asteroid.empty;
    for asteroid = asteroids
        if asteroid.isDestroyed
            asteroidSizeIndex = asteroid.sizeIndex;
            if asteroidSizeIndex == 1
                continue;
            elseif asteroid.makeChildren
                newAsteroids(end+1:end+2) = getSplitAsteroids(asteroid);
            end
        else
            newAsteroids(end+1) = asteroid; %#ok<SAGROW>
        end
    end
    asteroids = newAsteroids;
    
    % Move asteroids
    for asteroid = asteroids
        asteroid.move(dt);
    end

    % Move player (and bullets)
    player.handleInput(keys, dt);
    player.move(dt);

    % Check for player-asteroid collisions
    for asteroid = asteroids
        % Check if asteroid and player are close enough to overlap (this saves computational time when player and asteroid are far apart)
        if ~doCirclesOverlap(player.position, player.greatestRadius, asteroid.position, asteroid.greatestRadius)
            continue
        end
        % More accurately detect if player and asteroid have collided
        if polygonCollision(player.getGlobalShape(), asteroid.getGlobalShape())
            player.takeDamage(1);
            asteroid.isDestroyed = true; % Destroy asteroid
            asteroid.makeChildren = false; % Don't split asteroid
            if player.lives <= 0
                gameRunning = false;
                gameOver(player, ax)
            end
        end
    end

    % Check for bullet-asteroid collisions
    for bullet = player.bullets
        for asteroid = asteroids
            asteroidShape = asteroid.getGlobalShape();
            if inpolygon(bullet.position(1), bullet.position(2), asteroidShape(1,:), asteroidShape(2,:))
                asteroid.isDestroyed = true;
                bullet.isAlive = false;
                player.addScore(10);
            end
        end
    end
        

    % Draw everything
    player.draw(); % Draw player (and bullets)
    for asteroid = asteroids
        asteroid.draw(); % Draw asteroids
    end
    drawUI(ax, minx, maxx, miny, maxy, player); % Draw UI elements

    elapsed = toc(tFrame);
    pauseTime = max(0, dt - elapsed);
    if pauseTime > 2
        break
    end
    pause(pauseTime)
end