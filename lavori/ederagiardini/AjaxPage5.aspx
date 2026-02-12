<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AjaxPage5.aspx.cs" Inherits="AjaxPage5" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
            <div style="position:absolute;width:100%;top:150px;"><img src="images/contattimap.jpg" style="width:100%;"/></div>
            <div style="position:absolute; left:100px; top:510px;">
                
                <div style="position:absolute; top:0px;left:400px; width: 20px; height: 20px; background-image: url('images/conriqdxup.png'); background-repeat: no-repeat; "></div>
                <div style="position:absolute; top:20px;left:400px; width: 20px; height: 300px; background-image: url('images/conriqdxce.png'); background-repeat: repeat-y; "></div>
                <div style="position:absolute; top:320px;left:400px; width: 20px; height: 20px; background-image: url('images/conriqdxdw.png'); background-repeat: no-repeat; "></div>
                <div style="position:absolute; top:320px;left:20px; width: 380px; height: 20px; background-image: url('images/conriqcedw.png'); background-repeat: repeat-x; "></div>
                <div style="position:absolute; top:320px;left:0px; width: 20px; height: 20px; background-image: url('images/conriqcesx.png'); background-repeat: no-repeat; "></div>
                <div style="position:absolute; top:30px;left:40px">
                    <div style="position:absolute; top:0px;">Cognome<div style="position:absolute; top:0px; left:90px;"><input id="TXsendcognome" type="text" /></div></div>
                    <div style="position:absolute; top:30px;">Nome<div style="position:absolute; top:0px; left:90px;"><input id="TXsendnome" type="text" /></div></div>
                    <div style="position:absolute; top:60px;">email<div style="position:absolute; top:0px; left:90px;"><input id="TXsendemail" type="text" /></div></div>
                    <div style="position:absolute; top:90px;">Telefono<div style="position:absolute; top:0px; left:90px;"><input id="TXsendtelefono" type="text" /></div></div>
                    <div style="position:absolute; top:120px;">Righiesta<div style="position:absolute; top:30px; left:0px;"><textarea id="TXsendnote" cols="35" rows="5"></textarea></div></div>
                    <div style="position:absolute; top:240px;"><input type="button" name="button" value="Invia" onclick="emailsend();" /></div>
                </div>
                <div style="position:absolute; top:30px; left:500px; width:300px; text-align: center;">
                    Edera 
                    <br />Via dellevie n. 30 – 10100 Torino(To)
                    <br />Tel. – Fax 011.980.40.40
                    <br />C.F./ P.I. 1234567891
                    <br />Sito: www.hh.it
                    <br />E – mail: info@xxx.it
                    <br /><br />
                    <img src="images/richiediinfo.jpg" />
                </div>
            </div>
    </form>
</body>
</html>
