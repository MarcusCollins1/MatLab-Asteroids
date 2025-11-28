function keyUp(src, event)
% Handles a key release by updating the stored keys
% keyUp(src, event)

keys = guidata(src); % get data on src

switch event.Key
    case 'leftarrow',   keys.left = false;
    case 'a',           keys.left = false;
    case 'rightarrow',  keys.right = false;
    case 'd',           keys.right = false;
    case 'uparrow',     keys.up = false;
    case 'w',           keys.up = false;
    case 'space',       keys.space = false;
end

guidata(src, keys) % update the data in guidata

end