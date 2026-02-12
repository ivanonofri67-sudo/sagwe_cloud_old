/* Next v3 scripts */

function showgiacenzetip(text) {
    showtip ('<b>Giacenze:</b><br>' + text);
}

function showtip(text) {
    if (!document.getElementById)
        return;
    if (obj = document.getElementById('floatingpopup'))
        obj.innerHTML = text;
    _showlayer('floatingpopup');
}

function hidetip() {
    _mTimer = setTimeout("_hidelayer('floatingpopup')", 1500);
}

function togglebigimage(a,b) {
    _showhide(a, '');
    _showhide(b, 'none');
}

function _hidelayer(id) {
    clearTimeout(_mTimer);
    if (!document.getElementById)
        return;
    if (_mFloatingPopup = document.getElementById(id))
        with (_mFloatingPopup) {
            innerHTML = '';
            style.display = 'none';
        }
}

function _showlayer(id) {
    if (!document.getElementById)
        return;
    var _mFloatingPopup = document.getElementById(id);
    if (_mFloatingPopup)
        with (_mFloatingPopup) {
            style.top = (_mouseY - 12)+'px';
            style.left = (_mouseX - 10 - 200)+'px';
            style.display = '';
        }
}

function _getElementById (id) {
    if (!document.getElementById)
        return;
    return document.getElementById(id);
}

function _showhide (id, state) {
    if (obj = _getElementById(id)) {
        with (obj) {
            if (state)
                style.display = '';
            else
                style.display = 'none';
        }
    }
}