function drawShape(shape, colour)
% Draws shape on figure in the specified colour
% drawShape(shape, colour)

x = shape(1,:);
y = shape(2,:);
plot(x,y, colour)
resetAxis()

end