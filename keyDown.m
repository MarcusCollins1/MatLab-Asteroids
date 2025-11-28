function keyDown(src, event)
% Handles a key press by updating the stored keys
% keyDown(src, event)

keys = guidata(src); % get data on src

switch event.Key
    case 'leftarrow',   keys.left = true;
    case 'a',           keys.left = true;
    case 'rightarrow',  keys.right = true;
    case 'd',           keys.right = true;
    case 'uparrow',     keys.up = true;
    case 'w',           keys.up = true;
    case 'space',       keys.space = true;
end

guidata(src, keys) % update the data in guidata

end