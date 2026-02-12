<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AjaxPage3.aspx.cs" Inherits="AjaxPage3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<script type="text/javascript">
        var colorriga = "#FF9933";
        var totvotostazione = 0;
        var totvotosanrocco = 0;
        var totvotodaval = 0;
        var totvotoaurora = 0;
        var totvotocastello = 0;
        var totvotorosella = 0;
    $(document).ready(function () {
        
        refreshgare();


    });
  

    function refreshgare2() {
        var Ref = firebase.database().ref('garevoto')
        Ref.on("child_added", function (snapshot) {

            vgara = snapshot.child("gara").val();
            vvotostazione = snapshot.child("votostazione").val();
            vvotosanrocco = snapshot.child("votosanrocco").val();
            vvotodaval = snapshot.child("votodaval").val();
            vvotoaurora = snapshot.child("votoaurora").val();
            vvotocastello = snapshot.child("votocastello").val();
            vvotorosella = snapshot.child("votorosella").val();
            //alert(vgara + "-" + vvotostazione + "-" + vvotosanrocco + "-" + vvotodaval)
            if (colorriga == "#fbaa59") { colorriga = "#FF9933" } else { colorriga = "#fbaa59" };
            $("#tabvoti").append('<tr style="background-color: ' + colorriga + '"><td class="tdgare">' + vgara + '</td><td class="tdvoti">' + vvotostazione + '</td><td class="tdvoti">' + vvotosanrocco + '</td><td class="tdvoti">' + vvotodaval + '</td><td class="tdvoti">' + vvotoaurora + '</td><td class="tdvoti">' + vvotocastello + '</td><td class="tdvoti">' + vvotorosella + '</td></tr>');

            totvotostazione += vvotostazione*1;
            totvotosanrocco += vvotosanrocco;
            totvotodaval += vvotodaval;
            totvotoaurora += vvotoaurora;
            totvotocastello += vvotocastello;
            totvotorosella += vvotorosella;
            $("#divclassi1").html(totvotostazione);

        }, function (errorObject) {


        });
    }
    function refreshgare() {
        var Ref = firebase.database().ref('garevoto')
        Ref.once("value").then(function (snapshot) {
            snapshot.forEach(function (childSnapshot) {
                var value = childSnapshot.val();
                vkey = childSnapshot.key;
                vgara = value.gara;
                vvotostazione = value.votostazione;
                //vgara = snapshot.child("gara").val();
                //vvotostazione = snapshot.child("votostazione").val();
                
                vvotosanrocco = value.votosanrocco;
                vvotodaval = value.votodaval;
                vvotoaurora = value.votoaurora;
                vvotocastello = value.votocastello;
                vvotorosella = value.votorosella;
                if (colorriga == "#fbaa59") { colorriga = "#FF9933" } else { colorriga = "#fbaa59" };
                $("#tabvoti").append('<tr onclick="trvoticlick(\'' + vkey + '\');" style="cursor:pointer; background-color: ' + colorriga + '"><td class="tdgare">' + vgara + '</td><td class="tdvoti">' + vvotostazione + '</td><td class="tdvoti">' + vvotosanrocco + '</td><td class="tdvoti">' + vvotodaval + '</td><td class="tdvoti">' + vvotoaurora + '</td><td class="tdvoti">' + vvotocastello + '</td><td class="tdvoti">' + vvotorosella + '</td></tr>');
                totvotostazione += vvotostazione * 1;
                totvotosanrocco += vvotosanrocco * 1;
                totvotodaval += vvotodaval * 1;
                totvotoaurora += vvotoaurora * 1;
                totvotocastello += vvotocastello * 1;
                totvotorosella += vvotorosella * 1;
            })
            var arr = [[totvotostazione, 'stazione'], [totvotosanrocco, 'sanrocco'], [totvotodaval, 'daval'], [totvotoaurora, 'aurora'], [totvotocastello, 'castello'], [totvotorosella, 'rosella']];

            arr = arr.sort(function (a, b) {
                return a[0] - b[0];
            });

            $("#divclassi1").html(arr[5][0] + ' Punti');
            $("#divclassi2").html(arr[4][0] + ' Punti');
            $("#divclassi3").html(arr[3][0] + ' Punti');
            $("#divclassi4").html(arr[2][0] + ' Punti');
            $("#divclassi5").html(arr[1][0] + ' Punti');
            $("#divclassi6").html(arr[0][0] + ' Punti');
            $("#imgclassi1").html('<img src="image/bt' + arr[5][1] + '.png" style="width: 70px" />');
            $("#imgclassi2").html('<img src="image/bt' + arr[4][1] + '.png" style="width: 70px" />');
            $("#imgclassi3").html('<img src="image/bt' + arr[3][1] + '.png" style="width: 70px" />');
            $("#imgclassi4").html('<img src="image/bt' + arr[2][1] + '.png" style="width: 70px" />');
            $("#imgclassi5").html('<img src="image/bt' + arr[1][1] + '.png" style="width: 70px" />');
            $("#imgclassi6").html('<img src="image/bt' + arr[0][1] + '.png" style="width: 70px" />');

        });
    }

    function clickgarcle(ope) {
        if (ope == 'g') {
            $("#sfotasto").css("background", "url(image/tastosfogara.png) no-repeat");
            $("#divgare").css("display", "block");
            $("#divclassi").css("display", "none");
        } else {
            $("#sfotasto").css("background", "url(image/tastosfoclassi.png) no-repeat");
            $("#divgare").css("display", "none");
            $("#divclassi").css("display", "block");
        }
    }
    function trvoticlick(ky) {
        if (loginbool) {
            $("#divopacovoti").css("display", "block");
            $("#ifmodi").css("display", "block");
            $("#editvotokey").val(ky);
            var Refedit = firebase.database().ref('garevoto/' + ky);
            Refedit.once("value").then(function (snapshot) {
                vgara = snapshot.child("gara").val();
                vvotostazione = snapshot.child("votostazione").val();
                vvotosanrocco = snapshot.child("votosanrocco").val();
                vvotodaval = snapshot.child("votodaval").val();
                vvotoaurora = snapshot.child("votoaurora").val();
                vvotocastello = snapshot.child("votocastello").val();
                vvotorosella = snapshot.child("votorosella").val();
                $("#editgioco").val(vgara);
                $("#editvotostazione").val(vvotostazione);
                $("#editvotosanrocco").val(vvotosanrocco);
                $("#editvotodaval").val(vvotodaval);
                $("#editvotoaurora").val(vvotoaurora);
                $("#editvotocastello").val(vvotocastello);
                $("#editvotorosella").val(vvotorosella);
            });
        }
    }
    function editconf(ope) {

        switch (ope) {
            case "mod":
                //alert('garevoto/' + $("#editvotokey").val());
                firebase.database().ref('garevoto/' + $("#editvotokey").val()).set({
                    gara:  $("#editgioco").val(),
                    votostazione: $("#editvotostazione").val(),
                    votosanrocco: $("#editvotosanrocco").val(),
                    votodaval: $("#editvotodaval").val(),
                    votoaurora: $("#editvotoaurora").val(),
                    votocastello: $("#editvotocastello").val(),
                    votorosella: $("#editvotorosella").val()
                });
                break;
            case "add":
                var newPostKey = firebase.database().ref().child('garevoto').push().key;
                firebase.database().ref('garevoto/' + newPostKey).set({
                    gara: $("#editgioco").val(),
                    votostazione: $("#editvotostazione").val(),
                    votosanrocco: $("#editvotosanrocco").val(),
                    votodaval: $("#editvotodaval").val(),
                    votoaurora: $("#editvotoaurora").val(),
                    votocastello: $("#editvotocastello").val(),
                    votorosella: $("#editvotorosella").val()
                });
                break;
            case "del":
                firebase.database().ref('garevoto/' + $("#editvotokey").val()).remove();
                break;
        }
        selpage = 0;
        menuclick(3);

    }
    function editannullaclick() {
        $("#divopacovoti").css("display", "none");
        $("#ifmodi").css("display", "none");
    }
</script>
<body>
    <form id="form1" runat="server">
    <div id="sfotasto"></div>
    <div id="tastogara" class="tastogarclass" onclick="clickgarcle('g');"></div>
    <div id="tastoclassi" class="tastoclaclass" onclick="clickgarcle('c');"></div>
    <div id="divgare">
        <table id="tabvoti" style="width: 100%;" border="1">
            <tr>
                <td style="text-align: center; font-family: 'Old English Text MT'; font-size: xx-large; color: #FF0000;">Gioco</td>
                <td style="width: 60px; text-align: center;"><img src="image/btstazione.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btsanrocco.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btdaval.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btaurora.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btcastello.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btrosella.png" style="width: 50px" /></td>
            </tr>
        </table>
    </div>
    <div id="divclassi">
        <table id="tabclassi" style="width: 660px; margin-left: 100px;" border="1">
            <tr>
                <td class="tdclassi1">1° Classificato</td>
                <td id="imgclassi1" class="tdclassi2"></td>
                <td id="divclassi1" class="tdclassi3"></td>
            </tr>
            <tr>
                <td class="tdclassi1">2° Classificato</td>
                <td id="imgclassi2" class="tdclassi2"></td>
                <td id="divclassi2" class="tdclassi3"></td>
            </tr>
            <tr>
                <td class="tdclassi1">3° Classificato</td>
                <td id="imgclassi3" class="tdclassi2"></td>
                <td id="divclassi3" class="tdclassi3"></td>
            </tr>
            <tr>
                <td class="tdclassi1">4° Classificato</td>
                <td id="imgclassi4" class="tdclassi2"></td>
                <td id="divclassi4" class="tdclassi3"></td>
            </tr>
            <tr>
                <td class="tdclassi1">5° Classificato</td>
                <td id="imgclassi5" class="tdclassi2"></td>
                <td id="divclassi5" class="tdclassi3"></td>
            </tr>
            <tr>
                <td class="tdclassi1">6° Classificato</td>
                <td id="imgclassi6" class="tdclassi2"></td>
                <td id="divclassi6" class="tdclassi3"></td>
            </tr>
        </table>
    </div>  
    <div id="divopacovoti" style="display:none; position: absolute;top:0px;left:0px; width:100%; height:100%;"></div>

    <div id="ifmodi" style="display:none; position: absolute; top: 20px; left: 50%; width:800px;height:160px; margin-left: -400px; background-color: #808080;border-radius:5px;">
        <table id="tabvotiedit" style="width: 100%;" border="1">
            
            <tr>
                <td style="text-align: center; font-family: 'Old English Text MT'; font-size: xx-large; color: #FF0000;">Gioco</td>
                <td style="width: 60px; text-align: center;"><img src="image/btstazione.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btsanrocco.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btdaval.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btaurora.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btcastello.png" style="width: 50px" /></td>
                <td style="width: 60px; text-align: center;"><img src="image/btrosella.png" style="width: 50px" /></td>
            </tr>
            <tr>
                <td><input id="editvotokey" type="hidden" /><input id="editgioco" type="text" style="width: 400px" /></td>
                <td style="width: 60px; text-align: center;"><input id="editvotostazione" type="text" style="width: 40px" /></td>
                <td style="width: 60px; text-align: center;"><input id="editvotosanrocco" type="text" style="width: 40px" /></td>
                <td style="width: 60px; text-align: center;"><input id="editvotodaval" type="text" style="width: 40px" /></td>
                <td style="width: 60px; text-align: center;"><input id="editvotoaurora" type="text" style="width: 40px" /></td>
                <td style="width: 60px; text-align: center;"><input id="editvotocastello" type="text" style="width: 40px" /></td>
                <td style="width: 60px; text-align: center;"><input id="editvotorosella" type="text" style="width: 40px" /></td>
            </tr>
            <tr>
                <td colspan="7">
                    <input id="bteditadd" type="button" value="Aggiungi riga" onclick="editconf('add')" style="margin-left:10px;margin-top:10px;cursor:pointer;" />
                    <input id="bteditmod" type="button" value="Modifica riga" onclick="editconf('mod')" style="margin-left:10px;margin-top:10px;cursor:pointer;" />
                    <input id="bteditdel" type="button" value="Cancella riga" onclick="editconf('del')" style="margin-left:10px;margin-top:10px;cursor:pointer;" />
                    <input id="bteditann" type="button" value="Annulla" onclick="editannullaclick();" style="margin-left:10px;margin-top:10px;cursor:pointer;" />
                </td>
            </tr>
            
        </table>
    </div>
    </form>
</body>
</html>
