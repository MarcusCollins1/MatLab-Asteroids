classdef Asteroid < handle
    %Asteroid Class representing an asteroid in the game

    properties
        position % [x;y]
        velocity % [vx;vy]
        angle = 0; % radians
        angularVelocity % radians per second

        isDestroyed = false;
        makeChildren = true;

        asteroidShape
        sizes = [0.5 0.75 1];
        sizeIndex
        size
        greatestRadius

        minx
        maxx
        miny
        maxy
        screenWidth
        screenHeight
    end
        
    methods
        function obj = Asteroid(position, velocity, angularVelocity, sizeIndex, minx, maxx, miny, maxy)
            obj.position = position;
            obj.velocity = velocity;
            obj.angularVelocity = angularVelocity;

            obj.asteroidShape = randomAsteroidShape();
            obj.sizeIndex = sizeIndex;
            obj.size = obj.sizes(sizeIndex);
            obj.greatestRadius = max(vecnorm(obj.asteroidShape, 2, 1));

            obj.minx = minx;
            obj.maxx = maxx;
            obj.miny = miny;
            obj.maxy = maxy;
            obj.screenWidth = maxx - minx;
            obj.screenHeight = maxy - miny;
        end

        function move(obj, dt)
            obj.position = obj.position + obj.velocity * dt;
            obj.angle = obj.angle + obj.angularVelocity * dt;
            % Keep asteroid on screen
            while (obj.position(1) < obj.minx) && (obj.velocity(1) < 0)
                obj.position(1) = obj.position(1) + obj.screenWidth;
            end
            while (obj.position(1) > obj.maxx) && (obj.velocity(1) > 0)
                obj.position(1) = obj.position(1) - obj.screenWidth;
            end
            while (obj.position(2) < obj.miny) && (obj.velocity(2) < 0)
                obj.position(2) = obj.position(2) + obj.screenHeight;
            end
            while (obj.position(2) > obj.maxy) && (obj.velocity(2) > 0)
                obj.position(2) = obj.position(2) - obj.screenHeight;
            end
        end

        function draw(obj)
            % Draw filled in shape
            fillShape(obj.getGlobalShape(),'w')
        end
    
        function shape = getGlobalShape(obj)
            % Rotate asteroid shape
            rotatedAsteroid = rotateShape(obj.size * obj.asteroidShape, obj.angle);
            % Translate asteroid shape
            shape = translateShape(rotatedAsteroid, obj.position);
        end
    end
end