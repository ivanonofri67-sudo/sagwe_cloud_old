<%@ Page Language="VB" AutoEventWireup="false" CodeFile="index.aspx.vb" Inherits="index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link href="sagcss/stylesag.css" rel="stylesheet" />
    <script src="sagjs/jquery-1.10.2.js"></script>
    <title>SAGWEB - Software</title>
</head>
<script type="text/javascript">
    var divslim_width = -4000;
    var tumbsel = 1;
    var nav_sel = 0;
    $(document).ready(function () {
        setInterval(function () { animateslider(); }, 5000);
        $("#prestumb" + tumbsel).css("opacity", "1");
        $("#presbuttumb" + tumbsel).addClass("divbottumbnavsel");

        //funzione per querystring
        $.QueryString = (function (a) {
            if (a == "") return {};
            var b = {};
            for (var i = 0; i < a.length; ++i) {
                var p = a[i].split('=', 2);
                if (p.length != 2) continue;
                b[p[0]] = decodeURIComponent(p[1].replace(/\+/g, " "));
            }
            return b;
        })(window.location.search.substr(1).split('&'))

        pagesel = "" + $.QueryString["page"];

        if (pagesel=="3") 
        {
            $.get('indpage3.aspx', '', function (data) { $('#ajaxpage').html(data); });
        } 
        else if (pagesel=="21")
        {
            $.get('indpage21.aspx', '', function (data) { $('#ajaxpage').html(data); });
        }
        else
        {
            $.get('indpage1.aspx', '', function (data) { $('#ajaxpage').html(data); });
        }
    });
    function nav_click(ope) {
        $("#nav_win" + nav_sel).css("display", "none");
        if (nav_sel != ope) {
            nav_sel = ope;
            $("#nav_win" + nav_sel).css("display", "block");
        } else {
            nav_sel = 0;
        }
        if (ope == 1) { location.href = "index.aspx" };
        if (ope == 3) { location.href = "index.aspx?page=3" };
        if (ope == 21) { location.href = "index.aspx?page=21" };
        if (ope == 51) { location.href = "http://www.sagweb.it/menusag.aspx" };
              //  $('#DivVendiord').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-mini.gif' alt='Attendi'/></div>")
       // $.get('indpage1.aspx', 'IDc=' + $('#').val() + '&pag=' + pag + '&IDAz=', function (data) { $('#DivVendiord').html(data); });

    }

    function animateslider() {
        //alert($("#divslimtop").width());
        if ($("#divslim").position().left - $("#divslimtop").width() >= divslim_width) {
            $("#divslim").animate({
                left: "-=2000"
            }, 500, function () {
                $("#prestumb" + tumbsel).css("opacity", "0.4");
                $("#presbuttumb" + tumbsel).removeClass("divbottumbnavsel");
                tumbsel++;
                $("#prestumb" + tumbsel).css("opacity", "1");
                $("#presbuttumb" + tumbsel).addClass("divbottumbnavsel");
                // Animation complete.
            });
        } else {
            $("#divslim").animate({
                left: "0"
            }, 500, function () {
                $("#prestumb" + tumbsel).css("opacity", "0.4");
                $("#presbuttumb" + tumbsel).removeClass("divbottumbnavsel");
                tumbsel = 1;
                $("#prestumb" + tumbsel).css("opacity", "1");
                $("#presbuttumb" + tumbsel).addClass("divbottumbnavsel");
                // Animation complete.
            });
        }
    }
    function animateslidermanu(tumb) {
        $("#divslim").animate({
            left: ""+((tumb*2000*-1)+2000)
        }, 500, function () {
            $("#prestumb" + tumbsel).css("opacity", "0.4");
            $("#presbuttumb" + tumbsel).removeClass("divbottumbnavsel");
            tumbsel = tumb;
            $("#prestumb" + tumbsel).css("opacity", "1");
            $("#presbuttumb" + tumbsel).addClass("divbottumbnavsel");
            // Animation complete.
        });
    }
    function emailsend() {

        var txvalidate = true;
        if ($("#TXsendcognome").val() == "") { txvalidate = false; $("#TXsendcognome").addClass("TXsendred"); } else { $("#TXsendcognome").removeClass("TXsendred"); };
        if ($("#TXsendnome").val() == "") { txvalidate = false; $("#TXsendnome").addClass("TXsendred"); } else { $("#TXsendnome").removeClass("TXsendred"); };
        if (($("#TXsendemail").val() == "")) {
            txvalidate = false;
            $("#TXsendemail").addClass("TXsendred");
        } else {
            $("#TXsendemail").removeClass("TXsendred");
        };
        if (txvalidate) {
            var formData = new FormData();
            formData.append('TXsendcognome', $("#TXsendcognome").val());
            formData.append('TXsendnome', $("#TXsendnome").val());
            formData.append('TXsendemail', $("#TXsendemail").val());
            formData.append('TXsendtelefono', $("#TXsendtelefono").val());
            formData.append('TXsendnote', $("#TXsendnote").val());

            deleteok = true;
            $.ajax({
                type: 'post',
                url: 'Ajaxemail.ashx',
                data: formData,
                success: function (status) {
                    if (status != 'error') {
                        $("#esitocontatto").css("display", "block");
                    }
                },
                processData: false,
                contentType: false,
                error: function () {
                    alert("Errore Update immagine!");
                }
            });
        }

    }
</script>
<body>
    <form id="form1" runat="server">
 
    <header>
        <div style=" box-shadow: 0 2px 8px rgba(0,0,0,0.8);z-index: 500; position: relative;background: white;">
            <div class="logo" onclick="location.href='index.aspx'"></div>
            <div class="nav_div">
                <div class="nav_item" onclick="nav_click(1)" >Home</div>
                <div class="nav_item" onclick="nav_click(2)" >Prodotti e Soluzioni</div>
                <div class="nav_item" onclick="nav_click(3)" >Contatti</div>
                <div class="nav_item" onclick="nav_click(4)" >Chi siamo</div>
            </div>

        </div>
        <div class="nav_window" id="nav_win2">
            <div style="width: 300px; height: 180px; border-right-style: dotted; border-right-width: 1px; border-right-color: #666666;  top: 20px; left: 20px; padding-left: 20px; float: left;">
                <div style="font-size: x-large; color: #3366FF; border-bottom-style: dotted; border-bottom-width: 1px; border-bottom-color: #666666;">Prodotti</div>
                <div style="font-size: medium; color: #3366FF; background-image: url('sagimg/sele_list.png'); background-repeat: no-repeat; padding-left: 30px; margin-top: 10px; vertical-align: middle; cursor: pointer;" onclick="nav_click(21)">GestiSag</div>
                <div style="font-size: small; color: #3366FF; padding-left: 30px; margin-top: 10px;">Gestionale per piccole e medie aziende completamente online.Lavori dovunque e senza limiti di postazioni.<br />Gestione clienti e fornitori, magazzino, conti bancari e molto altro.<br />Nessun dato presente in azienda.</div>

            </div>
            <div style="width: 300px; height: 180px; border-right-style: dotted; border-right-width: 1px; border-right-color: #666666;  top: 20px; left: 20px; padding-left: 20px;float: left;">
                <div style="font-size: medium; color: #3366FF; background-image: url('sagimg/sele_list.png'); background-repeat: no-repeat; padding-left: 30px; margin-top: 10px; vertical-align: middle; cursor: pointer;" onclick="">CondoSag</div>
                <div style="font-size: small; color: #3366FF; padding-left: 30px; margin-top: 10px;">Gestionale per amministratori di condomini completamente online. Anagrafica condomini, suddivisione spese millesimi e metodi manuali.</div>

            </div>

        </div>
    </header>
    <div id="ajaxpage">



    </div> 

    </form>
</body>
</html>
