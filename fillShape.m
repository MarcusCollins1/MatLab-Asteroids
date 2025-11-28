function fillShape(shape, color)
% Fills shape on figure in the specified colour
% fillShape(shape, color)
x = shape(1,:);
y = shape(2,:);
patch(x, y, color, 'EdgeColor', 'none');
resetAxis()
end