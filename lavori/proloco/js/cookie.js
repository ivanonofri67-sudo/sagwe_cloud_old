function apri_cookie() {
    with (document) {
        getElementById('box_avviso_cookie').style.display = "block";
    }
}
function getCookie(c_name) {
    var i, x, y, ARRcookies = document.cookie.split(";");
    for (i = 0; i < ARRcookies.length; i++) {
        x = ARRcookies[i].substr(0, ARRcookies[i].indexOf("="));
        y = ARRcookies[i].substr(ARRcookies[i].indexOf("=") + 1);
        x = x.replace(/^\s+|\s+$/g, "");
        if (x == c_name) {
            return unescape(y);
        }
    }
}
function displayNotification(c_action) {
    setTimeout('apri_cookie()', 1000);
}
function doAccept() {
    setCookie("jsCookieCheck", null, 365);
    document.getElementById('box_avviso_cookie').style.display = "none";
    //    location.reload(true);
}
function doNotAccept(c_action) {
    if (c_action == 1) {
        setCookie("jsNoCookieCheck", null, 365);
        //		location.reload(true);
        document.getElementById('box_avviso_cookie').style.display = "none";
    } else {
        window.location.replace("https://www.google.com/");
    }
}
function setCookie(c_name, value, exdays) {
    var exdate = new Date();
    exdate.setDate(exdate.getDate() + exdays);
    var c_value = escape(value) + ((exdays == null) ? "" : "; expires=" + exdate.toUTCString() + "; path=/");
    document.cookie = c_name + "=" + c_value;
}
function checkCookie(c_action) {
    var cookieName = "jsCookieCheck";
    var cookieNameNo = "jsNoCookieCheck";
    var cookieChk = getCookie(cookieName);
    var cookieChkNo = getCookie(cookieNameNo);
    if (cookieChk != null && cookieChk != "") {
        setCookie(cookieName, cookieChk, 365);
    }
    else if (cookieChkNo != null && cookieChkNo != "") {
        setCookie(cookieNameNo, cookieChkNo, 365);
    }
    else {
        displayNotification(c_action);
    }
}
var blockOrCarryOn = 1;
checkCookie(blockOrCarryOn);