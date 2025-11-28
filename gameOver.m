function gameOver(player, ax)
% Displays game over message
% gameOver(player, ax)
% Inputs:
%   player: Player object representing the player
%   ax: axes to display message on
score = player.score;
msg = ['Game Over! Your score: ' num2str(score)];
disp(msg)

text(ax, 0, 0, 1, msg, 'Color', 'r', 'FontSize', 25, 'VerticalAlignment', 'middle', 'HorizontalAlignment', 'center')
end