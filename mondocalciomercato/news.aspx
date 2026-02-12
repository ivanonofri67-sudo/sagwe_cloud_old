<%@ Page Language="C#" AutoEventWireup="true" CodeFile="news.aspx.cs" Inherits="news" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
    </form>
</body>
</html>






        //extern div 2
        _find = myString2.IndexOf("<div style=\"width: 100%; max-width: 468px; height:", 0, myString2.Length);
        if (_find > 1)
        {
            _findend = myString2.IndexOf("<div class=\"links", _find, myString2.Length - _find);
            myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend);
        }
        



        //OUTBRAIN
        _find = myString2.IndexOf("<div class=\"OUTBRAIN", 0, myString2.Length);
        if (_find > 1)
        {
            _findend = myString2.IndexOf("</script>", _find, myString2.Length - _find);
            _find2 = myString2.IndexOf("</script>", _findend, myString2.Length - _findend);
            if(_find2 > 1) { _findend = _find2; }
            myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend+9);
        }