<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Palio dei Borghi - Airasca</title>
    <meta name="description" content="Palio dei Borghi Airasca" />
    <meta name="keywords" content="palio, borgo, borghi, stazione, aurora, san rocco, daval, castello, rosella, airasca, torino, piemonte, festa" />
    <link rel="shortcut icon" href="image/favicon.ico" />
    <link href="css/style.css" rel="stylesheet" type="text/css"/>
    <script src="js/jquery-1.10.2.js"></script>
    <script src="https://www.gstatic.com/firebasejs/4.9.0/firebase.js"></script>
</head>
<script type="text/javascript">
    var slidecount = 1;
    var selpage = 0;
    var gallerysel = 0;
    var loginbool = false;
    var numfoto = 0;
    var urlarr = [];
    var htlmdivtumb = ""
    var config = {
        apiKey: "AIzaSyCrZg8p8mOWDstcfN120fWZOzrZsafieiQ",
        authDomain: "palioborghiairasca.firebaseapp.com",
        databaseURL: "https://palioborghiairasca.firebaseio.com",
        projectId: "palioborghiairasca",
        storageBucket: "palioborghiairasca.appspot.com",
        messagingSenderId: "770736200482"
    };
    firebase.initializeApp(config);
    var storageRef = firebase.storage().ref();

    $(document).ready(function () {
        setInterval(function () {

            $("#slider" + slidecount).fadeOut(1000, "linear");
            slidecount++;
            if (slidecount == 5) { slidecount = 1; }
            $("#slider" + slidecount).fadeIn({ queue: false, duration: 'slow' });
        }, 3000);
        var Ref = firebase.database().ref('numfoto')
        Ref.on("value", function (snapshot) {
            numfoto = snapshot.val();
        }, function (errorObject) {

        });
        
        
    });
    function loginfun(pswinp) {
        var Ref = firebase.database().ref('pwslogin')
        Ref.on("value", function (snapshot) {
            pwslogin = snapshot.val();
        }, function (errorObject) {

        });
        if (pwslogin == pswinp) {
            loginbool = true;
            $("#divlogout").css("display", "block");
            $("#divlogin").css("display", "none");
            $("#logattivo").css("display", "block");
            
        } else {
            alert("Errore password");
        }
    }
    function logoutfun() {
        loginbool = false;
        $("#divlogout").css("display", "none");
        $("#divlogin").css("display", "block");
        $("#logattivo").css("display", "none");
    }

    function caricafoto(numf) {
        //firebase.initializeApp(config);
        
        //var storageRef = firebase.storage().ref();
        tt = 1;
        for (i = 1; i <= numf; i++) {
            var starsRef = storageRef.child('gallery/gal2017_'+ i +'.jpg');
            starsRef.getDownloadURL().then(function (url) {
                url.slice(url.search("gal20"))

                tt = url.substr(0, url.search(".jpg"));
                tt = tt.slice(tt.search("gal2017_")+8);

                htlmdivtumb = '<img id="imgtunb' + tt + '" class="tumbgallery" alt="' + tt + '" src="' + url + '" onclick="tumbclick(' + tt + ');"/>';
                //alert("htlmdivtumb : " + htlmdivtumb + " - tt :" + tt);
                $("#divgallery").html($("#divgallery").html() + htlmdivtumb);
           
            }).catch(function (error) {
                alert(error);
            });
        }

    };
    function tumbclick(imgn) {
        $("#divopaco").show();
        $("#idfotogallery").fadeIn(500, "linear");
        var starsRef = storageRef.child('gallery/gal2017_' + imgn + '.jpg');
        starsRef.getDownloadURL().then(function (url) {
             $("#idfotogallerysrc").html('<img src="' + url + '" style="width: 800px" />');
        }).catch(function (error) {
            alert(error);
        });
        gallerysel = imgn;
    }
    function galleryclose() {

        $("#idfotogallery").fadeOut(500, "linear", function () { $("#idfotogallerysrc").html(''); });
        $("#divopaco").css("display", "none");


    };
    function galleryscorre(opz) {

        if (opz == "+") { gallerysel++; } else { gallerysel--; }
        if (gallerysel == 0) { gallerysel = numfoto }
        if (gallerysel > numfoto) { gallerysel = 1; }
        tumbclick(gallerysel);

    };
    function menuclick(selclick) {
        hhdiv = 0;
        $("#butnav" + selpage).removeClass("buttonclasssel");
        

        
            
        $("#divwl").show();

        $("#divorobot").hide();
        $('#divajax').hide();

        $("#divoro").animate({ height: "0px" }, 500, function () {
            
            if (selclick != selpage) {
                selpage = selclick;
                $("#butnav" + selpage).addClass("buttonclasssel");
                switch (selclick) {
                    case 1:
                        hhdiv = 1000;
                        break
                    case 2:
                        hhdiv = 300;
                        break
                    case 3:
                        hhdiv = 770;
                        break
                    case 4:
                        hhdiv = 300;
                        break
                    case 5:
                        hhdiv = 300;
                        break
                    default:
                        hhdiv = 0;
                }
                 
                $("#divwl").hide();
                $("#divoro").animate({ height: hhdiv+"px" }, 500, function () {
                    $("#divajax").css("height", (hhdiv - 35) + "px");
                    $("#divorobot").css("top", (hhdiv + 550) + "px");
                    $('#divajax').show();
                    $("#divorobot").show();
                    $('#divajax').html("<div align='center' style='vertical-align: middle; top:200px; width: 100%; height: 100%; position: absolute'><img src='image/loading-mini.gif' alt='Attendi'/></div>")
                    
                    $.get('AjaxPage' + selclick + '.aspx', 'IDc=', function (data) { $('#divajax').html(data); });
                })
            } else {
                selpage = 0;
            }
        });
        
    }
    function menuborghi(borgo) {
        switch (borgo) {
            case "stazione":
                hhdiv = 1300;
                break;
            case "sanrocco":
                hhdiv = 1100;
                break;
            case "daval":
                hhdiv = 1100;
                break;
            case "aurora":
                hhdiv = 1600;
                break;
            case "castello":
                hhdiv = 1100;
                break;
            case "rosella":
                hhdiv = 1100;
                break;
            case "mappa":
                hhdiv = 1100;
                break;
            default:
                hhdiv = 0;
        }
        $("#divoro").animate({ height: hhdiv + "px" }, 500, function () {
            $("#divajax").css("height", (hhdiv - 35) + "px");
            $("#divorobot").css("top", (hhdiv + 550) + "px");
            $('#divajax').html("<div align='center' style='vertical-align: middle; top:200px; width: 100%; height: 100%; position: absolute'><img src='image/loading-mini.gif' alt='Attendi'/></div>")

            $.get('AjaxPage2sub.aspx', 'borgo=' + borgo, function (data) { $('#divajax').html(data); });
        })


    }
    
</script>
<body>
    <form id="form1" runat="server">
    <div id="divwl" onclick="window.open('http://www.worklinecomputer.it');">Realizzazione Work line computer</div>
    <div style="width: 960px; height: 690px; margin: 0 auto; position: relative;">
        <div id="slider1" style="position:absolute;left:232px;  top:189px;"><img src="image/fotohead1.jpg" style="width:100%;"/></div>
        <div id="slider2" style="position:absolute;left:232px;  top:189px;"><img src="image/fotohead2.jpg" style="width:100%;"/></div>
        <div id="slider3" style="position:absolute;left:232px;  top:189px;"><img src="image/fotohead3.jpg" style="width:100%;"/></div>
        <div id="slider4" style="position:absolute;left:232px;  top:189px;"><img src="image/fotohead4.jpg" style="width:100%;"/></div>
        
        <div style="position:absolute; top:600px;">
            <div style="position:absolute; left:10px; top:10px;cursor:pointer;"><img src="image/logoprolocoapp.png" /></div>
            <div style="position:absolute; left:150px; top:10px;width:650px; font-family: 'Old English Text MT'; font-size: xx-large;color:red; text-shadow: 1px 1px #000000;">Benvenuti dove tradizione ed amicizia sono di casa.</div>
            <div style="position:absolute; left:820px; top:10px;width:130px;height:60px;background:#d9c30f; border-radius:5px;box-shadow:#000000 2px 2px;">
                <div style="position:absolute; left:7px; top:2px;font-family: 'Old English Text MT'; font-size: large;color:red; text-shadow: 1px 1px #000000;">Area Riservata</div>
                <div style="position:absolute; left:7px; top:30px;">
                    <div id="divlogin">
                        <input id="passw" type="password" style="width: 75px" /><input id="btpassw" type="button" value="►" onclick="loginfun($('#passw').val());" style="cursor:pointer;margin-left:5px;"/>
                    </div>
                    <div id="divlogout" style="display:none;">
                        <input id="btlogout" type="button" value="Logout" onclick="logoutfun();" style="cursor:pointer;margin-left:25px;"/>
                    </div>
                </div>
            </div>
        </div>


        <div id="divoro" style="position:absolute; background:url(image/oro_middle.png) repeat-y;  top:550px; width:960px; height:0px;">
            <div id="divajax" style=" position:absolute; top:30px; left:15px; width:920px; "></div>
        </div>
        <div id="divorobot" style="position:absolute;background:url(image/oro_bot.png) no-repeat;  top:950px; width:960px; height:50px; display: none;"></div>
        
        <div style="position:absolute; width:960px; top:0px;height:580px;"><img src="image/cartastrappata.png" style="width:100%;"/></div>
        <div style="position:absolute;right:20px;  top:0px;"><img src="image/drappo.png" style="width:100%;"/></div>
        <div id="logattivo" style="position:absolute;right:20px;  top:480px;color:red;display:none;">Login attivo</div>
        <div style="position:absolute;left:0px;  top:500px;width:960px;">
            <div id="butnav1" class="buttonclass" onclick="menuclick(1);">Calendario</div>
            <div id="butnav2" class="buttonclass" onclick="menuclick(2);">I Borghi</div>
            <div id="butnav3" class="buttonclass" onclick="menuclick(3);">Classifiche</div>
            <div id="butnav4" class="buttonclass" onclick="menuclick(4);">Galleria</div>
            <div id="butnav5" class="buttonclass" onclick="menuclick(5);">Il Comune</div>
        </div>
    </div>
    <div id="divopaco" style="display:none; position: absolute;top:0px;left:0px; width:100%; height:100%; opacity:0.8; background-color:#808080;"></div>
    <div id="idfotogallery" style="display:none; padding: 10px; border: 2px solid #808080; position: absolute; top: 10px; left: 50%; margin-left: -400px; background-color: #808080;border-radius:5px;">
        <div id="idfotogallerysrc">
            <img src="image/loading-mini.gif" style="width: 500px" />
        </div>
        <div style="margin: 10px; position: absolute; top: 0px; right: 0px; background-color: #000000; border-radius:5px; color:white; font-size: xx-large; text-align: center; vertical-align: middle; cursor: pointer; width: 35px; height: 35px; " onclick="galleryclose();">x</div>
        <div id="fotoarrowsx" onclick="galleryscorre('-');" style="position: absolute;top: 300px; left:20px; height: 32px; width: 32px; background-image: url('image/arrowsx.gif'); background-repeat: no-repeat; cursor: pointer"></div>
        <div id="fotorarrowdx" onclick="galleryscorre('+');" style="position: absolute;top: 300px; right:20px; height: 32px; width: 32px; background-image: url('image/arrowdx.gif'); background-repeat: no-repeat; cursor: pointer"></div>
    </div>

    </form>
</body>
</html>
