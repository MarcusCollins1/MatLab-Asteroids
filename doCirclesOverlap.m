function overlap = doCirclesOverlap(pos1, r1, pos2, r2)
%Returns boolean on whether or not 2 circles at pos1 and pos2 with radii r1 and r2 overlap
%overlap = doCirclesOverlap(pos1, r1, pos2, r2)
%INPUTS:
% pos1: position of the centre of circle1
% r1: radius of circle1
% pos2: position of the centre of circle2
% r2: radius of circle2

distance = norm(pos1-pos2);

overlap = distance <= (r1+r2);

end