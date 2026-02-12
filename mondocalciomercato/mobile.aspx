<%@ Page Language="C#" AutoEventWireup="true" CodeFile="mobile.aspx.cs" Inherits="mobile" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>MONDOcalciomercato: notizie di calcio e calciomercato</title>
    <meta name="description" content="Leggi MONDOcalciomercato: news, interviste, esclusive, calciomercato e rubriche di approfondimento sulla Serie A e calcio estero."/>

    <meta name="theme-color" content="#086203">
    <meta name="language" content="it">
    <link href="css/mobstyle.css?ts=<?=time()?>&quot“"" rel="stylesheet" />
        <link rel="canonical" href="<% =localdomainlevel2 %>/default.aspx">
        <link rel="next" href="<% =localdomainlevel2 %>/default.aspx?news=/ricerca/?start=30">
        <link rel="shortcut icon" sizes="144x144" href="img/144.png">
        <link rel="shortcut icon" sizes="36x36" href="img/36.png">
        <link rel="icon" sizes="16x16" href="img/favicon.ico">
        <meta name="viewport" content="width=device-width, maximum-scale=5, user-scalable=yes, initial-scale=1.0, shrink-to-fit=no">
        <!-- iphone,android -->

        <!-- blackberry -->


        <script>
            function getQueryParam(param) {
                var result = window.location.search.match(new RegExp("(\\?|&)" + param + "(\\[\\])?=([^&]*)"));
                return result ? result[3] : false;
            }

            /* Settaggio delle variabili */
            var platform = 'mobile';
            var asset_id = 'home';
            var checkTest = false;
            //	var checkTest   = ;
            var homeaddress = '';
            var menupanel = '?mob=1';
            var indirizzo = window.location.pathname.split('/');
            var word = getQueryParam('word');
            var zona = 'default';
            var azione = 'home';
            var idsezione = '';
            var titolo_art = '';
            var sezione_art = '';
            var archivio = false;
            var start = 30;
            var TCCR = '1a698f24e6966c68d1e39c86b1e48bee';

            if (!navigator.userAgent.match(/bot|crawler|facebookexternalhit|yahoo/i)) {
                var d = window.location.hostname.split('.').slice(-2).join('.');

                var n = "";
                if (azione == "read")
                    n = location.pathname.split("-").slice(-1)[0];
                if (isNaN(parseFloat(n)) || !isFinite(n))
                    n = "";
                var idtmw = document.URL.match(/idtmw=([0-9]+)/);
                if (idtmw !== null)
                    n = idtmw[1];

                var r = "";
                if (document.referrer.match(/^https?:\/\/t.co/))
                    r = " T";
                if (document.referrer.match(/^https?:\/\/(.*)\.facebook.com/))
                    r = " F";

                fetch("https://www." + d + "/pixel", {
                    method: "POST",
                    headers: {
                        "Content-type": "application/x-www-form-urlencoded"
                    },
                    body: "d=" + d + "&n=" + n + "&r=" + r
                });
            }

            /* Settaggio della searchbar (con titoletto) */
            var searchbar = false;
            if (indirizzo[1] != '' && word == '')
                searchbar = indirizzo[1].replace(/-/gi, " ").replace(/_/gi, " ").toUpperCase();
            else if (azione == 'search') {
                searchbar = 'Ricerca';
                if (word != false && word != '')
                    searchbar = searchbar + ' per ' + word.toUpperCase()
            } else if (azione == 'contatti')
                searchbar = azione.toUpperCase();
            indirizzo = indirizzo[1].replace("-", "");
            if (word == false)
                word = '';


        </script>



        <script>
            function showHideFormazioni(elementViewID) {
                if (elementViewID == 'formazione_squadra1') {
                    document.getElementById('switch_formazioni2').className = document.getElementById('switch_formazioni2').className.replace(/(?:^|\s)sel(?!\S)/g, '');
                    document.getElementById('switch_formazioni1').className += ' sel';
                } else if (elementViewID == 'formazione_squadra2') {
                    document.getElementById('switch_formazioni1').className = document.getElementById('switch_formazioni1').className.replace(/(?:^|\s)sel(?!\S)/g, '');
                    document.getElementById('switch_formazioni2').className += ' sel';
                }

                document.getElementById('formazione_squadra1').style.display = (elementViewID == 'formazione_squadra1') ? 'block' : 'none';
                document.getElementById('formazione_squadra2').style.display = (elementViewID == 'formazione_squadra2') ? 'block' : 'none';
            }

            function addListener(element, type, callback) {
                if (element.addEventListener)
                    element.addEventListener(type, callback);
                else if (element.attachEvent)
                    element.attachEvent('on' + type, callback);
            }
        </script>
  
        <script>
            function hideCmpAlert() {
                if (localStorage.getItem("tccCmpAlert") === null) {
                    localStorage.setItem("tccCmpAlert", new Date().toGMTString());
                }

                var tccCmpAlert = document.getElementById("tccCmpAlert");
                if (tccCmpAlert) {
                    tccCmpAlert.remove();

                    document.getElementById("mp_footer").style.paddingBottom = "0";

                    // 4strokemedia
                    var player4sOverMsg = document.getElementById("player4sOverMsg");
                    player4sOverMsg.parentNode.removeChild(player4sOverMsg);
                }
            }

            function showCmpAlert() {
                if (localStorage.getItem("tccCmpAlert") === null) {
                    var clr = "#086203";

                    var tccCmpAlert = document.createElement("div");
                    tccCmpAlert.setAttribute("id", "tccCmpAlert");
                    tccCmpAlert.style.cssText = "width:100%;height:100%;position:fixed;background-color:#00000080;z-index:999998;top:0;left:0;";

                    var tccCmpAlertContent = document.createElement("div");
                    tccCmpAlertContent.style.cssText = 'position:fixed;bottom:15%;left:50%;transform:translateX(-50%);width:88%;height:65%;padding:.8em;border-radius:0.2em;z-index:999;background-color:#fff;color:#000;line-height:1.5em;z-index:999999;max-width:600px;';

                    var txtTitle = document.createElement("p");
                    txtTitle.innerHTML = "Contribuisci a mantenere questo sito gratuito";
                    txtTitle.style.cssText = 'font-weight:bold;font-size:130%;margin:0 auto 0.6em auto;';

                    var txtInfo1 = document.createElement("p");
                    txtInfo1.innerHTML = "Riusciamo a fornire informazione gratuita grazie alla pubblicità erogata dai nostri partner.<br>Accettando i consensi richiesti permetti ad i nostri partner di creare un'esperienza personalizzata ed offrirti un miglior servizio.<br>Avrai comunque la possibilità di revocare il consenso in qualunque momento.";
                    txtInfo1.style.cssText = 'margin:0 auto 0.6em auto;';

                    var btnAgree = document.createElement("span");
                    btnAgree.style.cssText = 'padding:1em;border-radius:0.2em;background-color:' + clr + ';color:#fff;text-transform:uppercase;font-weight:bold;cursor:pointer;display:inline-block;margin:0 auto 0.6em auto;width:90%;max-width:300px;text-align:center;';
                    btnAgree.innerHTML = 'Accetta tutto';
                    addListener(btnAgree, "click", () => {
                        window.__lxG__consent__.showConsent();
                        setTimeout(() => {
                            document.querySelector("a.cl-consent__btn[data-role=b_agree]").click();
                        }
                            , 20);
                        //	__tcfapi("addEventListener", 2, (tcData, success) => {
                        //		if (success && tcData.eventStatus === "cmpuishown") {
                        //			document.querySelector("a.cl-consent__btn[data-role=b_agree]").click();
                        //			__tcfapi('removeEventListener', 2, (success) => { }, tcData.listenerId);
                        //		}
                        //	});
                    }
                    );

                    var btnDecline = document.createElement("span");
                    btnDecline.style.cssText = 'padding:1em;border-radius:0.2em;background-color:rgba(0,0,0,.1);color:' + clr + '80;text-transform:uppercase;font-weight:bold;cursor:pointer;display:inline-block;margin:0 auto 0.6em auto;width:90%;max-width:300px;text-align:center;';
                    btnDecline.innerHTML = 'Accetta solo cookie necessari';
                    addListener(btnDecline, "click", hideCmpAlert);

                    var txtInfo2 = document.createElement("p");
                    txtInfo2.innerHTML = "Selezionando “Accetta tutto”, vedrai più spesso annunci su argomenti che ti interessano.<br>Selezionando “Accetta solo cookie necessari” vedrai annunci generici non necessariamente attinenti ad i tuoi interessi.";
                    txtInfo2.style.cssText = 'margin:0 auto 0.6em auto;font-size:90%;';

                    if (window.location.hostname == 'www.tuttomercatoweb.com') {
                        tccCmpAlert.style["font-size"] = "1.2em";
                        tccCmpAlertContent.style["padding"] = "4em";
                        tccCmpAlertContent.style["max-width"] = "920px";
                        txtTitle.style["margin-bottom"] = "2em";
                        txtInfo1.style["margin-bottom"] = "2em";
                        btnAgree.style["margin-bottom"] = "2em";
                        btnDecline.style["margin-bottom"] = "2em";
                    }

                    tccCmpAlertContent.appendChild(txtTitle);
                    tccCmpAlertContent.appendChild(txtInfo1);
                    tccCmpAlertContent.appendChild(btnAgree);
                    tccCmpAlertContent.appendChild(document.createElement("br"));
                    tccCmpAlertContent.appendChild(btnDecline);
                    tccCmpAlertContent.appendChild(txtInfo2);
                    tccCmpAlert.appendChild(tccCmpAlertContent);
                    document.body.appendChild(tccCmpAlert);

                    document.getElementById("mp_footer").style.paddingBottom = (tccCmpAlert.offsetHeight + 16) + "px";

                }
            }

            function addListener(element, type, callback) {
                if (element.addEventListener) {
                    element.addEventListener(type, callback);
                } else if (element.attachEvent) {
                    element.attachEvent('on' + type, callback);
                }
            }

       
            function TCCEuPubConsentExists() {
                return -1 != document.cookie.search("euconsent-v2")
            }
            function TCCLoadScript() {
                var t = document.getElementsByClassName("tcc-script")
                    , e = document.createDocumentFragment();
                for (i = 0; i < t.length; i++) {
                    for (s = document.createElement("script"),
                        j = 0; j < t[i].attributes.length; j++) {
                        var n = t[i].attributes[j];
                        n.specified && ("type" == n.name ? s.setAttribute("type", "text/javascript") : "data-src" == n.name ? s.setAttribute("src", n.value) : "class" == n.name ? s.setAttribute(n.name, n.value.replace("tcc-script", "")) : s.setAttribute(n.name, n.value))
                    }
                    s.innerHTML = t[i].innerHTML,
                        e.appendChild(s)
                }
                document.body.appendChild(e)
            }
            function TCCLoadAfterConsent() {
                euPubConsentExists && TCCLoadScript()
            }
            var euPubConsentExists = TCCEuPubConsentExists();
            window.addEventListener ? window.addEventListener("load", TCCLoadAfterConsent) : window.attachEvent && window.attachEvent("onload", TCCLoadAfterConsent);
        </script>


</head>

<body>
    <form id="form1" runat="server">
        <div>
        </div>
    </form>
    <div class="container">
        <div class="shadow">
	        <div class="header">
		        <div class="groupbutton">
			        <span class="group"><a href="/" title="Home"><span class="tmw-font-icon">
                        <img src="img/ico_home-mob.png" /></span></a></span><!--
			        --><span class="group" onclick="showHideSearch();"><span id="searchIcon" class="tmw-font-icon"><img src="img/ico_srch-mob.png" /></span>
		           </span>
		        </div>
		        <div class="groupbutton right" onclick="javascript:window.location.reload();">
			        <span class="group">
				        <span class="tmw-font-icon">
                            <img src="img/ico_relo-mob.png" /></span>
			        </span>
		        </div>
		        <span class="logo"><a href="/" title="Home"><img src="img/mobile-light.png" alt="MONDOcalciomercato: notizie di calcio e calciomercato"></a></span>
			</div>
	        <div class="panel">
		        <div>
			        <span id="menuBtn" class="upper" onclick="removeKwSel(); showHidePanel(1);">Menù</span>
			        <span id="homeBtn" class="upper selected" onclick="showHidePanel(0); otherAction();">Notizie</span>
			        <script>
                        if ('' == '') {
                            document.write('');
                        }
                    </script>
		        </div>
		        <div id="searchPanel" class="searchbar" style="display: none;">
			        <form action="<% =localdomain %>" method="get" name="form">
				        <input type="hidden" name="action" value="searchform">
				        <div class="input"><input type="text" name="word" value="" placeholder="Cerca" id="searchPanelInput"/></div>
				        <div class="box">
					        <span class="group">
                                <span class="tmw-font-icon search" onclick="form.submit();"></span>
					        </span>
				        </div>
			        </form>
		        </div>
	        </div>
        </div>
        <script>
            if (azione == 'search' && window.location.pathname.indexOf("/tag/") > -1) {
                var a = window.location.pathname.split("/");
                var keyword = a[2].split("-");
                var idkeyword = keyword[1];
                document.getElementById('keyBtn_' + idkeyword).classList.add('selected');
            } else if (azione == 'home') document.getElementById('homeBtn').classList.add('selected');

            function removeKwSel() {
                var x = document.getElementsByClassName("topicKey");
                for (var i = 0; i < x.length; i++) {
                    x[i].classList.remove('selected');
                }
            }

            function otherAction() {
                if (azione != 'home') {
                    window.location = '/';
                }
            }
        </script>
        <script>var tccLoad = [];</script>

     
 
        <asp:Label ID="Lbcorpo" runat="server" Text="" ></asp:Label>





        <div id="menuPanel" style="display:none;">
            <ul id="menuPanelUl"></ul>
            <div class="footer">

                <div>© MONDOcalciomercato</div>
                <div class="small">Testata giornalistica </div>	
                <div class="small"><a href="<% =mobiledomain %>?news=/privacy-policy/">Privacy Policy</a></div>
		        <div class="small"><a id="displayConsentUiLink" href="#">Consenso Cookie</a>
                    <script>document.getElementById('displayConsentUiLink').addEventListener('click',function(event){event.preventDefault();window.__lxG__consent__.showConsent();},false);</script>

		        </div>
            </div>
        </div>
        <script>
            var domain = '';
            domain += 'tuttomercatoweb.com';
            var static = 'https://tmw-storage.tcccdn.com/storage/';
            var menu = [["Ultime notizie", "\<% =mobiledomain %>", "6014997ec1c96cf9569c0398e470fc87.png", "mp_home"],
 
            ["Calciomercato 24H", "<% =mobiledomain %>?grp=\/calciomercato\/", "2824bac63aa55cd7694cea63bf7ea8b8.png", "mp_calciomercato"],

            
           
            ["Editoriale", "<% =mobiledomain %>?grp=\/editoriale\/", "https:\/\/tmw-static.tcccdn.com\/template\/new\/img\/icone\/100\/347c1a7d453224dab690c7e109dd8876.png", "mp_canale_editoriale", "Categorie"],
            ["Serie A", "<% =mobiledomain %>?grp=\/serie-a\/", "https:\/\/tmw-static.tcccdn.com\/template\/new\/img\/icone\/100\/b1efa719dde9c48b79f9ebd10f86a14a.png", "mp_canale_serie-a", "Categorie"],
            ["Serie B", "<% =mobiledomain %>?grp=\/serie-b\/", "https:\/\/tmw-static.tcccdn.com\/template\/new\/img\/icone\/100\/982ed93542cf17ee9d192a33bc13d458.png", "mp_canale_serie-b", "Categorie"],
            ["Serie C", "<% =mobiledomain %>?grp=\/serie-c\/", "https:\/\/tmw-static.tcccdn.com\/template\/new\/img\/icone\/100\/2d004722970dcc36092731318deb68a5.png", "mp_canale_serie-c", "Categorie"],
            ["Fantacalcio", "<% =mobiledomain %>?grp=\/fantacalcio\/", "https:\/\/tmw-static.tcccdn.com\/template\/new\/img\/icone\/100\/1b09df83c53f1c0178642cc274ff7360.png", "mp_canale_fantacalcio", "Categorie"],
            ["Calcio Estero", "<% =mobiledomain %>?grp=\/calcio-estero\/", "https:\/\/tmw-static.tcccdn.com\/template\/new\/img\/icone\/100\/953ed02fff9691af2f8f393c5bf70f2e.png", "mp_canale_calcio-estero", "Categorie"],
            ["Atalanta", "<% =mobiledomain %>?grp=\/atalanta\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/4-100.png", "mp_canale_atalanta", "Squadre Serie A"],
            ["Bologna", "<% =mobiledomain %>?grp=\/bologna\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/15-100.png", "mp_canale_bologna", "Squadre Serie A"],
            ["Cagliari", "<% =mobiledomain %>?grp=\/cagliari\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/6-100.png", "mp_canale_cagliari", "Squadre Serie A"],
            ["Empoli", "<% =mobiledomain %>?grp=\/empoli\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/24-100.png", "mp_canale_empoli", "Squadre Serie A"],
            ["Fiorentina", "<% =mobiledomain %>?grp=\/fiorentina\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/12-100.png", "mp_canale_fiorentina", "Squadre Serie A"],
            ["Frosinone", "<% =mobiledomain %>?grp=\/frosinone\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/62-100.png", "mp_canale_frosinone", "Squadre Serie A"],
            ["Genoa", "<% =mobiledomain %>?grp=\/genoa\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/9-100.png", "mp_canale_genoa", "Squadre Serie A"],
            ["Hellas Verona", "<% =mobiledomain %>?grp=\/hellasverona\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/81-100.png", "mp_canale_hellasverona", "Squadre Serie A"],
            ["Inter", "<% =mobiledomain %>?grp=\/inter\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/19-100.png", "mp_canale_inter", "Squadre Serie A"],
            ["Juventus", "<% =mobiledomain %>?grp=\/juventus\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/13-100.png", "mp_canale_juventus", "Squadre Serie A"],
            ["Lazio", "<% =mobiledomain %>?grp=\/lazio\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/7-100.png", "mp_canale_lazio", "Squadre Serie A"],
            ["Lecce", "<% =mobiledomain %>?grp=\/lecce\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/21-100.png", "mp_canale_lecce", "Squadre Serie A"],
            ["Milan", "<% =mobiledomain %>?grp=\/milan\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/14-100.png", "mp_canale_milan", "Squadre Serie A"],
            ["Monza", "<% =mobiledomain %>?grp=\/monza\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/78-100.png", "mp_canale_monza", "Squadre Serie A"],
            ["Napoli", "<% =mobiledomain %>?grp=\/napoli\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/17-100.png", "mp_canale_napoli", "Squadre Serie A"],
            ["Roma", "<% =mobiledomain %>?grp=\/roma\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/16-100.png", "mp_canale_roma", "Squadre Serie A"],
            ["Salernitana", "<% =mobiledomain %>?grp=\/salernitana\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/61-100.png", "mp_canale_salernitana", "Squadre Serie A"],
            ["Sassuolo", "<% =mobiledomain %>?grp=\/sassuolo\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/63-100.png", "mp_canale_sassuolo", "Squadre Serie A"],
            ["Torino", "<% =mobiledomain %>?grp=\/torino\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/20-100.png", "mp_canale_torino", "Squadre Serie A"],
            ["Udinese", "<% =mobiledomain %>?grp=\/udinese\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/22-100.png", "mp_canale_udinese", "Squadre Serie A"],
            ["Alessandria", "<% =mobiledomain %>?grp=\/alessandria\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/84-100.png", "mp_canale_alessandria", "Altre squadre"],
            ["Ascoli", "<% =mobiledomain %>?grp=\/ascoli\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/50-100.png", "mp_canale_ascoli", "Altre squadre"],
            ["Avellino", "<% =mobiledomain %>?grp=\/avellino\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/138-100.png", "mp_canale_avellino", "Altre squadre"],
            ["Bari", "<% =mobiledomain %>?grp=\/bari\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/47-100.png", "mp_canale_bari", "Altre squadre"],
            ["Benevento", "<% =mobiledomain %>?grp=\/benevento\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/89-100.png", "mp_canale_benevento", "Altre squadre"],
            ["Brescia", "<% =mobiledomain %>?grp=\/brescia\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/52-100.png", "mp_canale_brescia", "Altre squadre"],
            ["Casertana", "<% =mobiledomain %>?grp=\/casertana\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/417-100.png", "mp_canale_casertana", "Altre squadre"],
            ["Cesena", "<% =mobiledomain %>?grp=\/cesena\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/65-100.png", "mp_canale_cesena", "Altre squadre"],
            ["Cremonese", "<% =mobiledomain %>?grp=\/cremonese\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/74-100.png", "mp_canale_cremonese", "Altre squadre"],
            ["Latina", "<% =mobiledomain %>?grp=\/latina\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/147-100.png", "mp_canale_latina", "Altre squadre"],
            ["Livorno", "<% =mobiledomain %>?grp=\/livorno\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/26-100.png", "mp_canale_livorno", "Altre squadre"],
            ["Nocerina", "<% =mobiledomain %>?grp=\/nocerina\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/100-100.png", "mp_canale_nocerina", "Altre squadre"],
            ["Palermo", "<% =mobiledomain %>?grp=\/palermo\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/23-100.png", "mp_canale_palermo", "Altre squadre"],
            ["Parma", "<% =mobiledomain %>?grp=\/parma\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/25-100.png", "mp_canale_parma", "Altre squadre"],
            ["Perugia", "<% =mobiledomain %>?grp=\/perugia\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/160-100.png", "mp_canale_perugia", "Altre squadre"],
            ["Pescara", "<% =mobiledomain %>?grp=\/pescara\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/67-100.png", "mp_canale_pescara", "Altre squadre"],
            ["Pordenone", "<% =mobiledomain %>?grp=\/pordenone\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/1274-100.png", "mp_canale_pordenone", "Altre squadre"],
            ["Potenza", "<% =mobiledomain %>?grp=\/potenza\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/447-100.png", "mp_canale_potenza", "Altre squadre"],
            ["Reggina", "<% =mobiledomain %>?grp=\/reggina\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/11-100.png", "mp_canale_reggina", "Altre squadre"],
            ["Sampdoria", "<% =mobiledomain %>?grp=\/sampdoria\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/18-100.png", "mp_canale_sampdoria", "Altre squadre"],
            ["Spezia", "<% =mobiledomain %>?grp=\/spezia\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/83-100.png", "mp_canale_spezia", "Altre squadre"],
            ["Ternana", "<% =mobiledomain %>?grp=\/ternana\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/104-100.png", "mp_canale_ternana", "Altre squadre"],
            ["Turris", "<% =mobiledomain %>?grp=\/turris\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/1100-100.png", "mp_canale_turris", "Altre squadre"],
            ["Venezia", "<% =mobiledomain %>?grp=\/venezia\/", "https:\/\/tccdb-storage.tcccdn.com\/storage\/scudetti\/184-100.png", "mp_canale_venezia", "Altre squadre"]];
            var path = 'https://tmw-static.tcccdn.com/template/new/img/icone/36/';
            var step = 30;

            var panel = document.getElementById("menuPanel"), footer = document.getElementById("mp_footer");
            function showHidePanel(how) {
                var container = document.getElementById("container"), panelUl = document.getElementById("menuPanelUl"), menuBtn = document.getElementById("menuBtn"), homeBtn = document.getElementById("homeBtn"), gruppotmp = "";
                panelUl.innerHTML = "";
                for (var i = 0; i < menu.length; i++) {
                    void 0 !== menu[i][4] && menu[i][4] != gruppotmp && (gruppotmp = menu[i][4], panelUl.innerHTML += '<li class="first">' + gruppotmp + "</li>");
                    var img = menu[i][2]; img = -1 == img.indexOf("http") ? path + menu[i][2] : img;
                    var url = menu[i][1]; panelUl.innerHTML += '<li id="' + menu[i][3] + '"><a href="' + url + '"><span><img src="' + img + '" alt=""></span>' + menu[i][0] + "</a></li>"
                }
                if (1 == how) {
                    if ("" == menupanel) document.getElementById("mp_home").className = "selected";
                    else if ("live-partite" == menupanel) document.getElementById("mp_livepartite").className = "selected";
                    else if ("en" == menupanel) document.getElementById("mp_en").className = "selected";
                    else if ("media" == menupanel) document.getElementById("mp_media").className = "selected";
                    else if ("calciomercato" == menupanel) document.getElementById("mp_calciomercato").className = "selected";
                    else { var w = document.getElementById("mp_canale_" + menupanel); null != w && (w.className = "selected") }
                    panel.style.display = "block", container.style.display = "none", menuBtn.classList.add("selected"), homeBtn.classList.remove("selected")
                } else panel.style.display = "none", container.style.display = "block", menuBtn.classList.remove("selected"), homeBtn.classList.add("selected");
                container.style.display = 1 == how ? "none" : "block"
            } function showHideSearch() {
                var panel = document.getElementById("searchPanel"), panelInput = document.getElementById("searchPanelInput"), icon = document.getElementById("searchIcon"); "none" == panel.style.display || "" == panel.style.display ? (panel.style.display = "block", panelInput.focus()) : panel.style.display = "none", icon.classList.toggle("search"), icon.classList.toggle("close")
            } panel.innerHTML += '<div class="footer">' + footer.innerHTML + "</div>";






            function appendImg(e, t, i) {
                for (var d, o = t; o < t + i; o++)
                    "" !== e[o][0] && (d = document.getElementById("appimg" + e[o][0]),
                        "" !== e[o][1] && (d.innerHTML = '<img class="list-img-data" src="' + getPath(e[o][1], "thumb2") + '" alt="" style="width: 70px; height: 70px;">'))
            }
            var count;
            void 0 !== listImg && null !== listImg && "" !== listImg && (count = Math.min(listImg.length, 5), appendImg(listImg, 0, count));
        </script>
    </div>
</body>
</html>
