function keys = initInput(fig)
% Initialise the input manager and sets up keys to store state of key
% presses
% keys = initInput(fig)

keys.left = false;
keys.right = false;
keys.up = false;
keys.space = false;

guidata(fig, keys); % Store info about key state in guidata

% fig.WindowKeyPressFcn = @keyDown;
% fig.WindowKeyReleaseFcn = @keyUp;
figure(fig); % make fig the current figure
end