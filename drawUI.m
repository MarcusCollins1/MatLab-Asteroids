function drawUI(ax, minx, maxx, miny, maxy, player)
% Draws the UI elements such as score on figure
% drawUI(ax, minx, maxx, miny, maxy, player)
% INPUTS:
%   ax: axes handle
%   minx, maxx, miny, maxy: axis limits
%   player: Player object

scoreText = text(ax, minx, maxy, ['Score: ' num2str(player.score)], 'Color', 'w', 'FontSize', 14, 'VerticalAlignment', 'top', 'HorizontalAlignment', 'left');
scoreHeight = scoreText.Extent(4);
livesText = text(ax, minx, maxy - scoreHeight, ['Lives: ' num2str(player.lives)], 'Color', 'w', 'FontSize', 14, 'VerticalAlignment', 'top', 'HorizontalAlignment', 'left');
livesHeight = livesText.Extent(4);
end