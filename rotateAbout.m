function rotatedShape = rotateAbout(shape, angle, centre)
% Rotates a shape acw by a given angle (in radians) around point (x, y)
% rotatedShape = rotateAbout(shape, angle, x, y)
rotatedShape = translateShape(rotateShape(translateShape(shape, -centre), angle), centre);
end