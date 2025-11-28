classdef Bullet < handle
    %Bullet Class representing the bullets that the player can fire towards
    % asteroids

    properties
        position % [x;y]
        velocity % [vx;vy]
        angle % radians

        lifeTime = 1; % seconds
        age = 0; % seconds
        isAlive = true;

        bulletShape = 0.075 * [-1 1 1 -1 ; 1 1 -1 -1];

        minx
        maxx
        miny
        maxy
    end

    methods
        function obj = Bullet(position, speed, angle, minx, maxx, miny, maxy)
            obj.position = position;
            obj.angle = angle;
            obj.velocity = speed * [-sin(angle); cos(angle)];

            obj.minx = minx;
            obj.maxx = maxx;
            obj.miny = miny;
            obj.maxy = maxy;
        end

        function move(obj, dt)
            obj.position = obj.position + obj.velocity * dt;
            % Keep bullet on screen
            while obj.position(1) < obj.minx
                obj.position(1) = obj.position(1) + (obj.maxx - obj.minx);
            end
            while obj.position(1) > obj.maxx
                obj.position(1) = obj.position(1) - (obj.maxx - obj.minx);
            end
            while obj.position(2) < obj.miny
                obj.position(2) = obj.position(2) + (obj.maxy - obj.miny);
            end
            while obj.position(2) > obj.maxy
                obj.position(2) = obj.position(2) - (obj.maxy - obj.miny);
            end
            % Update age
            obj.age = obj.age + dt;
            if obj.age > obj.lifeTime
                obj.isAlive = false;
            end
        end

        function draw(obj)
            fillShape(obj.getGlobalShape(), 'w')
        end

        function shape = getGlobalShape(obj)
            % Rotate bullet shape
            rotatedBullet = rotateShape(obj.bulletShape, obj.angle);
            % Translate bullet shape
            shape = translateShape(rotatedBullet, obj.position);
        end
    end
end