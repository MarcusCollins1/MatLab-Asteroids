function collide = polygonCollision(poly1,poly2)
% Returns whether or not poly1 and poly 2 intersect
% collide = polygonCollision(poly1,poly2)
% INPUTS:
%   poly1: 2xN matrices of [x;y] coordinates
%   poly2: 2xM matrices of [x;y] coordinates
% OUTPUTS:
%   collide: boolean, true if polygons intersect, false otherwise

axes = [edgeNormals(poly1), edgeNormals(poly2)]; % 2xK matrix of axes to test
for k = 1:size(axes,2)
    axis = axes(:,k);
    % normalise axis to avoid large numbers
    axis = axis / norm(axis);
    projA = axis' * poly1;
    projB = axis' * poly2;
    if max(projA) < min(projB) || max(projB) < min(projA)
        collide = false;
        return;
    end
end
collide = true;
end

function axes = edgeNormals(poly)
% Returns column vectors normal to each edge of the polygon
% axes = edgeNormals(poly)
% INPUTS:
%   poly: 2xN matrix of [x;y] coordinates
% OUTPUTS:
%   axes: 2xN matrix of normal vectors to each edge
xs = poly(1,:); ys = poly(2,:);
% Ensure the polygon is closed
if xs(1) ~= xs(end) || ys(1) ~= ys(end)
    xs(end+1) = xs(1);
    ys(end+1) = ys(1);
end
edges = [xs(2:end) - xs(1:end-1); ys(2:end) - ys(1:end-1)]; % 2xN matrix of edge vectors
axes = [-edges(2,:); edges(1,:)]; % 2xN matrix of normal vectors
end