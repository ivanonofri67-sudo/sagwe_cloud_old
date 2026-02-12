<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" style="overflow-x:hidden;">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Home - Edera Giardini</title>
    <meta http-equiv="keywords" content="vendita Auto usate, vendita auto nuove, vendita auto nuove e usate, auto km0, auto da immatricolare, usato garantito, finanziamenti auto, ABT, AC Schnitzer, Acura, Alfa Romeo, Alpina, Artega, Ascari, Aston Martin, Audi, BMW, Bentley, Brabus, Breckland, Bugatti, Buick, Cadillac, Caparo, Carlsson, Caterham, Chevrolet, Chrysler, Citroen, Covini, Dacia, Daewoo, Daihatsu, Daimler, Dodge, Donkervoort, EDAG, Edo, Elfin, FM Auto, FPV, Farbio, Ferrari, Fiat, Fisker, Ford, GM, GMC, Gumpert, HSV, Hamann, Holden, Honda, Hummer, Hyundai, Infiniti, Isuzu, Italdesign, Jaguar, Jeep, KTM, Kia, Kleemann, Koenigsegg, LCC, Lada, Lamborghini, Lancia, Land Rover, Leblanc, Lexus, Lincoln, Lobini, Loremo, Lotus, MG, Mansory, Marcos, Maserati, Maybach, Mazda, Mazel, Mercedes-Benz, Mercury, Mindset, Mini, Mitsubishi, Mitsuoka, Morgan, Nismo, Nissan, Noble, ORCA, Oldsmobile, Opel, PGO, Pagani, Panoz, Peugeot, Pininfarina, Plymouth, Pontiac, Porsche, Proton, Renault, Rinspeed, Rolls-Royce, Rover, Saab, Saleen, Saturn, Scion, Seat, Skoda, Smart, Spyker, SsangYong, Startech, Stola, Strosek, StudioTorino, Subaru, Suzuki, TVR, TechArt, Tesla, Think, Toyota, Tramontana, Valmet, Vauxhall, Venturi, Volkswagen, Volvo, Wald, Wiesmann, Yes, Zagato, Home" />
    <meta http-equiv="description" content="vendita auto nuove, usate, km0, finanziamenti auto personalizzati - Home" />
    <link rel="shortcut icon" href="images/favicon.ico" />
    <link href="css/style.css" rel="stylesheet" type="text/css"/>
    <script src="js/jquery-1.10.2.js"></script>

</head>
<script>
  (function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){
  (i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o),
  m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m)
  })(window,document,'script','https://www.google-analytics.com/analytics.js','ga');

  ga('create', 'UA-91461190-1', 'auto');
  ga('send', 'pageview');

</script>
<script type="text/javascript">    
    var pagesel = 1;
    var pageselold = 1;
    var slidecount = 1;
    var menuservizisel = 0;
        $(document).ready(function () {
            $("#menunavtasto" + pagesel).addClass("menunavtastosel");
            animateslider("+");
            setInterval(function () { animateslider("+"); }, 5000);

            menunav_click(1);
        });

        function animateslider(opz) {
            
            $("#slidertxt" + slidecount).css("display", "none");
            $("#slidertxt" + slidecount).css("top", "100px");
            $("#slider" + slidecount).fadeOut(1000, "linear");
            if (opz == "+") { slidecount++; }  else { slidecount--; }
            if (slidecount == -1) { slidecount = 4}
            if (slidecount == 5) { slidecount = 1; }
            $("#slider" + slidecount).fadeIn(1000, "linear", function () {
                $("#slidertxt" + slidecount).fadeIn({ queue: false, duration: 'slow' });
                $("#slidertxt" + slidecount).animate({ top: "+=50px" }, 1500);
            });


        }
        //***** menunav barra **********************
        function menunav_click(ope) {
            if (ope > 30) {

                $("#btservizi" + menuservizisel).removeClass("btservizisel");
                menuservizisel = ope;
                $("#btservizi" + menuservizisel).addClass("btservizisel");
                $("#menuservizi").css("display", "block");
            } else {
                if (ope != 3) {
                $("#btservizi" + menuservizisel).removeClass("btservizisel");
                $("#menuservizi").css("display", "none");
                menuservizisel = 0;
                }
                
            };
            if (ope == 3) {
                if ($("#menunavtasto3sub").css("display") == "block") { $("#menunavtasto3sub").css("display", "none"); } else { $("#menunavtasto3sub").css("display", "block"); }
            } else {
                $("#menunavtasto3sub").css("display", "none");
            }
            $("#menunavtasto" + pageselold).removeClass("menunavtastosel");
            pageselold = ope;
            pagesel = ope;
            $("#menunavtasto" + pagesel).addClass("menunavtastosel");
            if (ope != 3) {
                //alert("menuservizisel=" + menuservizisel + "ope=" + ope);
                divmain_refresh(ope);
            }
            
        
        }
        function divmain_refresh(page) {
            $('#divmain').html("<div align='center' style='vertical-align: middle; top:200px; width: 100%; height: 100%; position: absolute'><img src='images/loading-mini.gif' alt='Attendi'/></div>")
            //alert('AjaxPage' + page + '.aspx');
            $.get('AjaxPage' + page + '.aspx', 'IDc=', function (data) { $('#divmain').html(data); });
        };
        function galleryopen(opz) {
            
            $("#idfotogallerysrc").html('<img src="images/gallery/' + opz + '" style="width: 500px" />');
            $("#divopaco").css("display", "block");
            //$("#idfotogallery").css("display", "block");
            $("#idfotogallery").fadeIn(500, "linear");
            
        };
        function galleryclose() {

            $("#idfotogallery").fadeOut(500, "linear", function () { $("#idfotogallerysrc").html('');});
            $("#divopaco").css("display", "none");
            

        };
        function emailsend() {
            
            var txvalidate = true;
            if ($("#TXsendcognome").val() == "") { txvalidate = false; $("#TXsendcognome").addClass("TXsendred"); } else { $("#TXsendcognome").removeClass("TXsendred"); };
            if ($("#TXsendnome").val() == "") { txvalidate = false; $("#TXsendnome").addClass("TXsendred"); } else { $("#TXsendnome").removeClass("TXsendred"); };
            if (($("#TXsendemail").val() == "") && ($("#TXsendtelefono").val() == "")) {
                txvalidate = false;
                $("#TXsendemail").addClass("TXsendred");
                $("#TXsendtelefono").addClass("TXsendred");
            } else {
                $("#TXsendemail").removeClass("TXsendred");
                $("#TXsendtelefono").removeClass("TXsendred");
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
                            deleteok = true;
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
    <div id="container" >
        <header class="header">
            <div id="outer-header" >
                <div id="inner-header">
                    <p id="logo" class="h1">
                        <a href="Default.aspx" rel="nofollow"><img src="images/login-logo.png" alt="Edera Giardini" /></a>
                    </p>
                    <div style="width: 100%; height: 30px; top: 0px; left: 0px;  color: #808080; position: absolute; vertical-align: middle; text-align: right; line-height: 30px; padding-right: 50px;">
                    info@auto.it    VIA DELLE VIE - 10100 - TORINO (TO) 3287121901 -
                    </div>
                </div>
            </div>
        </header>
        <div id="menuservizi" style="position: absolute; top: 240px; left: 20px; width: 200px;display:none; " >
            <div id="btservizi31" class="btservizi" onclick="menunav_click(31);">Realizzazione giardini,<br />parchi e aree verdi</div>
            <div id="btservizi32" class="btservizi" onclick="menunav_click(32);">Irrigazione</div>
            <div id="btservizi33" class="btservizi" onclick="menunav_click(33);">Manutenzione</div>
            <div id="btservizi34" class="btservizi" onclick="menunav_click(34);">Giardino roccioso</div>
            <div id="btservizi35" class="btservizi" onclick="menunav_click(35);">Tree climbing</div>
        </div>
        <div id="divmain"></div>
        <div class="menunavtastodivtoptrasp"></div>
        <div class="menunavtastodivtop">
            <div class="menunavtastodiv">
                <div id="menunavtasto1" class="menunavtasto" style="width: 150px;" onclick="menunav_click(1);">Home</div>
                <div id="menunavtasto3" class="menunavtasto" style="width: 150px;" onclick="menunav_click(3);">Servizi</div>
                <div id="menunavtasto3sub"  class="menunavtastosubdiv">
                    <div id="menunavtasto31" class="menunavtastosub" style="width: 165px;" onclick="menunav_click(31);">Realizzazione giardini, parchi e aree verdi</div>
                    <div id="menunavtasto32" class="menunavtastosub" style="width: 165px; line-height: 20px;" onclick="menunav_click(32);">Irrigazione</div>
                    <div id="menunavtasto33" class="menunavtastosub" style="width: 165px; line-height: 20px;" onclick="menunav_click(33);">Manutenzione</div>
                    <div id="menunavtasto34" class="menunavtastosub" style="width: 165px; line-height: 20px;" onclick="menunav_click(34);">Giardino roccioso</div>
                    <div id="menunavtasto35" class="menunavtastosub" style="width: 165px; line-height: 20px;" onclick="menunav_click(35);">Tree climbing</div>
                </div>
                    
                <div id="menunavtasto4" class="menunavtasto" style="width: 150px;" onclick="menunav_click(4);">Gallery</div>
                <div id="menunavtasto5" class="menunavtasto" style="width: 150px;" onclick="menunav_click(5);">Contatti</div>
            </div>
        </div>
        <div id="divopaco" style="display:none; position: absolute;top:0px;left:0px; width:100%; height:1500px; opacity:0.8; background-color:#808080;"></div>
        <div id="idfotogallery" style="display:none; padding: 10px; border: 2px solid #808080; position: absolute; top: 10px; left: 50%; margin-left: -250px; background-color: #808080;border-radius:5px;">
            <div id="idfotogallerysrc">
                <img src="images/gallery/gal1.jpg" style="width: 500px" />
            </div>
            <div style="margin: 10px; position: absolute; top: 0px; right: 0px; background-color: #000000; border-radius:5px; color:white; font-size: xx-large; text-align: center; vertical-align: middle; cursor: pointer; width: 35px; height: 35px; " onclick="galleryclose();">x</div>
        </div>
    </div>
    </form>
</body>
</html>
