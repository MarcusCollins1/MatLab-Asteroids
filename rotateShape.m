function rotatedShape = rotateShape(shape, angle)
% Rotates a shape acw by a given angle (in radians) around the origin
rotationMatrix = [cos(angle) -sin(angle); sin(angle) cos(angle)];
rotatedShape = rotationMatrix * shape;
end