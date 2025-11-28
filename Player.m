classdef Player < handle
    %PLAYER  Class representing the player-controlled ship in the game.
    %
    %   This class stores the player ship’s position, velocity, orientation,
    %   and movement parameters. It provides methods for applying thrust,
    %   rotating the ship, updating its motion, and drawing the ship on screen.


    properties
        position % [x;y]
        velocity = [0;0]; % [vx;vy];
        maxVelocity = 20;
        maxAccel = 10;
        angle = 0; % radians acw off pointing up
        angularVelocity = pi * (3/2); % radians per second
        lives = 3;

        shipShape = [0 0.3 -0.3 0; 0.5 -0.5 -0.5 0.5];
        fireShape = [-0.15 0.15 0 -0.15; -0.5 -0.5 -0.85 -0.5];
        thrustOn = false;
        greatestRadius

        lastSpaceKey = false; % whether space was pressed last frame

        bullets = Bullet.empty; % array of Bullet objects
        maxBullets = 7;

        score = 0;

        minx
        maxx
        miny
        maxy
        screenWidth
        screenHeight
    end

    methods
        function obj = Player(startingPos, minx, maxx, miny, maxy)
            obj.position = startingPos;

            obj.greatestRadius = max(vecnorm(obj.shipShape, 2, 1));

            obj.minx = minx;
            obj.maxx = maxx;
            obj.miny = miny;
            obj.maxy = maxy;
            obj.screenWidth = maxx - minx;
            obj.screenHeight = maxy - miny;
        end

        function handleInput(obj, keys, dt)
            if keys.left
                obj.angle = obj.angle + obj.angularVelocity * dt;
            end
            if keys.right
                obj.angle = obj.angle - obj.angularVelocity * dt;
            end
            if keys.up
                obj.applyThrust(dt);
            end
            obj.thrustOn = keys.up;
            if keys.space && ~obj.lastSpaceKey
                % Handle shooting logic here
                obj.shoot()
            end
            obj.lastSpaceKey = keys.space;
        end

        function move(obj, dt)
            obj.position = obj.position + obj.velocity * dt;
            % Keep player on screen
            while obj.position(1) < obj.minx
                obj.position(1) = obj.position(1) + obj.screenWidth;
            end
            while obj.position(1) > obj.maxx
                obj.position(1) = obj.position(1) - obj.screenWidth;
            end
            while obj.position(2) < obj.miny
                obj.position(2) = obj.position(2) + obj.screenHeight;
            end
            while obj.position(2) > obj.maxy
                obj.position(2) = obj.position(2) - obj.screenHeight;
            end
        
            % Move bullets
            for bullet = obj.bullets
                bullet.move(dt);
            end
            % Remove dead bullets
            obj.bullets = obj.bullets([obj.bullets.isAlive]);
        end

        function takeDamage(obj, amount)
            obj.lives = obj.lives - amount;
            if obj.lives <= 0
                % Add code here to deal with Player death
            end
        end
        
        function draw(obj)
            % Draw filled in shape
            fillShape(obj.getGlobalShape(),'w')

            % Draw thrust flame if thrust is on
            if obj.thrustOn
                rotatedFire = rotateShape(obj.fireShape, obj.angle);
                translatedFire = translateShape(rotatedFire, obj.position);
                fillShape(translatedFire,'r')
            end
            
            % Draw bullets
            for bullet = obj.bullets
                bullet.draw();
            end
        end

        function shape = getGlobalShape(obj)
            % Rotate ship
            rotatedShip = rotateShape(obj.shipShape, obj.angle); % ship is already centred at origin
            % Translate ship
            shape = translateShape(rotatedShip, obj.position);
        end

        function applyThrust(obj, dt)
            thrustDirection = [-sin(obj.angle); cos(obj.angle)];
            vProj = dot(obj.velocity, thrustDirection);

            scale = 1-(vProj/obj.maxVelocity);
            scale = max(0, scale); % prevent negative scaling
            accel = (scale * obj.maxAccel) * thrustDirection;
            
            obj.velocity = obj.velocity + accel*dt;
            currentSpeed = norm(obj.velocity);
            if currentSpeed > obj.maxVelocity
                obj.velocity = (obj.maxVelocity/currentSpeed)*obj.velocity;
            end
        end
    
        function shoot(obj)
            if length(obj.bullets) >= obj.maxBullets
                return; % cannot shoot more bullets
            end
            newBullet = Bullet(obj.position, 20, obj.angle, obj.minx, obj.maxx, obj.miny, obj.maxy);
            obj.bullets(end+1) = newBullet;
        end
    
        function addScore(obj, points)
            obj.score = obj.score + points;
        end
    end
end