<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link href="css/StyleSheet.css?ts=<?=time()?>&quot“" rel="stylesheet" />
    
    <title>MONDOcalciomercato: notizie di calcio e calciomercato</title>
    <meta name="description" content="Leggi MONDOcalciomercato: news, interviste, esclusive, calciomercato e rubriche di approfondimento sulla Serie A e calcio estero."/>
    <link rel="alternate" media="only screen and (max-width: 640px)" href="mobile.aspx">
    <meta name="theme-color" content="#086203">
    <link rel="shortcut icon" sizes="144x144" href="<% =localdomainlevel2 %>/img/144.png">
    <link rel="shortcut icon" sizes="36x36" href="<% =localdomainlevel2 %>/img/36.png">
    <link rel="icon" sizes="16x16" href="<% =localdomainlevel2 %>/img/favicon.ico">
    <% =LBmetafb %>
    <asp:Label ID="LBstylehead" runat="server" Text="" ></asp:Label>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
    <script async src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-8967922133542420"
     crossorigin="anonymous"></script>
<script>

    if (
        navigator.userAgent.match(/Android/i) ||
        navigator.userAgent.match(/webOS/i) ||
        navigator.userAgent.match(/iPhone/i) ||
        navigator.userAgent.match(/iPod/i) ||
        navigator.userAgent.match(/BlackBerry/i)
    ) {
        location.href = "https://www.sagweb.it/mondocalciomercato/mobile.aspx";
    }
    function addListener(element, type, callback) {
        if (element.addEventListener) element.addEventListener(type, callback);
        else if (element.attachEvent) element.attachEvent('on' + type, callback);
    }

    function getQueryParam(param) {
        var result = window.location.search.match(new RegExp("(\\?|&)" + param + "(\\[\\])?=([^&]*)"));
        return result ? result[3] : false;
    }

    /* Settaggio delle variabili */
    var platform = 'desktop';
    var asset_id = 'home';
    var menunav = '';
    var indirizzo = window.location.pathname.split('/');
    var word = '';
    if (word == '') word = getQueryParam('word');
    var zona = 'default';
    var azione = 'home';
    var idsezione = '';
    var titolo_art = '';
    var sezione_art = '';
    var now = 'lunedì 31 luglio 2023 ore 09:05';
    var squadra = '';
    var archivio = false;

    /* Settaggio della searchbar (con titoletto) */
    var searchbar = false;
    if (indirizzo[1] != '' && word == '') searchbar = indirizzo[1].replace(/-/gi, " ").replace(/_/gi, " ").toUpperCase();
    else if (azione == 'search') {
        searchbar = 'Ricerca';
        if (word != false && word != '') searchbar = searchbar + ' per ' + word.toUpperCase()
    } else if (azione == 'contatti') searchbar = azione.toUpperCase();
    indirizzo = indirizzo[1].replace('-', '');
    if (word == false) word = '';

    /* Caricamento asincrono degli script social (versione estesa commentata su main_all.js) */
    if ("read" == azione || "media" == azione) { var scripts = ["//connect.facebook.net/it_IT/all.js#xfbml=1"]; !function (e) { for (var t = 0, a = e.length; a > t; t++) { var o = document.createElement("script"); o.type = "text/javascript", o.async = !0, o.src = e[t]; var r = document.getElementsByTagName("script")[0]; r.parentNode.insertBefore(o, r) } }(scripts) }

    function lazyImage(id) {
        var imgs = document.getElementById(id);
        if (imgs !== undefined && imgs !== null) {
            var img = imgs.getElementsByTagName('IMG');
            if (img !== undefined && img !== null && img.length > 0) {
                for (var i = 0; i < img.length; i++) {
                    var datasrc = img[i].getAttribute('data-src');
                    if (datasrc !== undefined && datasrc !== null && datasrc !== '') img[i].src = datasrc;
                }
            }
        }
    }
    function popUp(URL, w, h, s, r) {
        day = new Date();
        id = day.getTime();
        eval("page" + id + " = window.open(URL, '" + id + "', 'toolbar=0,scrollbars='+s+',location=0,statusbar=0,menubar=0,resizable='+r+',width='+w+',height='+h+',left = 100,top = 80');");
    }
</script>


</head>
<body class="home sez">
    <form id="form1" runat="server" hidden="hidden">
        <div>
        </div>
        <asp:TextBox ID="sitohtml" runat="server" Columns="100" Height="498px" Rows="30" TextMode="MultiLine" Width="789px"></asp:TextBox>
       <asp:TextBox ID="sitohtml2" runat="server" Columns="100" Rows="30" TextMode="MultiLine" Width="789px"></asp:TextBox>
    </form>
	<div id="tcc-panel">
	<div class="left">
		<div>
			<span class="tcc-border">Menu</span>
			<a href="<% =localdomain %>?grp=/serie-a/">Serie A</a><a href="<% =localdomain %>?grp=/serie-b/">Serie B</a><a href="<% =localdomain %>?grp=/serie-c/">Serie C</a><a href="<% =localdomain %>?grp=/calcio-estero/">Calcio Estero</a><a href="<% =localdomain %>?grp=/calendario_classifica/serie_a/">Calendari</a>			<br/>
			<a href="<% =localdomain %>?grp=/live-partite/">Eventi Live</a><a href="<% =localdomain %>?grp=/calciomercato/">Calciomercato H24</a><a href="<% =localdomain %>?grp=/network/">Network</a><a href="<% =localdomain %>?grp=/contatti/">Contatti</a>		</div>
		<div>
			<span class="tcc-border">Canali Serie A</span>
			<a href="<% =localdomain %>?grp=/atalanta/" class="capitalize">atalanta</a><a href="<% =localdomain %>?grp=/bologna/" class="capitalize">bologna</a><a href="<% =localdomain %>?grp=/cagliari/" class="capitalize">cagliari</a><a href="<% =localdomain %>?grp=/empoli/" class="capitalize">empoli</a><a href="<% =localdomain %>?grp=/fiorentina/" class="capitalize">fiorentina</a><a href="<% =localdomain %>?grp=/frosinone/" class="capitalize">frosinone</a><a href="<% =localdomain %>?grp=/genoa/" class="capitalize">genoa</a><a href="<% =localdomain %>?grp=/hellasverona/" class="capitalize">hellas verona</a><a href="<% =localdomain %>?grp=/inter/" class="capitalize">inter</a><a href="<% =localdomain %>?grp=/juventus/" class="capitalize">juventus</a><a href="<% =localdomain %>?grp=/lazio/" class="capitalize">lazio</a><a href="<% =localdomain %>?grp=/lecce/" class="capitalize">lecce</a><a href="<% =localdomain %>?grp=/milan/" class="capitalize">milan</a><a href="<% =localdomain %>?grp=/monza/" class="capitalize">monza</a><a href="<% =localdomain %>?grp=/napoli/" class="capitalize">napoli</a><a href="<% =localdomain %>?grp=/roma/" class="capitalize">roma</a><a href="<% =localdomain %>?grp=/salernitana/" class="capitalize">salernitana</a><a href="<% =localdomain %>?grp=/sassuolo/" class="capitalize">sassuolo</a><a href="<% =localdomain %>?grp=/torino/" class="capitalize">torino</a><a href="<% =localdomain %>?grp=/udinese/" class="capitalize">udinese</a>		</div>
		<div>
			<span class="tcc-border">Canali altre squadre</span>
			<a href="<% =localdomain %>?grp=/alessandria/" class="capitalize">alessandria</a><a href="<% =localdomain %>?grp=/ascoli/" class="capitalize">ascoli</a><a href="<% =localdomain %>?grp=/avellino/" class="capitalize">avellino</a><a href="<% =localdomain %>?grp=/bari/" class="capitalize">bari</a><a href="<% =localdomain %>?grp=/benevento/" class="capitalize">benevento</a><a href="<% =localdomain %>?grp=/brescia/" class="capitalize">brescia</a><a href="<% =localdomain %>?grp=/casertana/" class="capitalize">casertana</a><a href="<% =localdomain %>?grp=/cesena/" class="capitalize">cesena</a><a href="<% =localdomain %>?grp=/latina/" class="capitalize">latina</a><a href="<% =localdomain %>?grp=/livorno/" class="capitalize">livorno</a><a href="<% =localdomain %>?grp=/nocerina/" class="capitalize">nocerina</a><a href="<% =localdomain %>?grp=/palermo/" class="capitalize">palermo</a><a href="<% =localdomain %>?grp=/parma/" class="capitalize">parma</a><a href="<% =localdomain %>?grp=/perugia/" class="capitalize">perugia</a><a href="<% =localdomain %>?grp=/pescara/" class="capitalize">pescara</a><a href="<% =localdomain %>?grp=/pordenone/" class="capitalize">pordenone</a><a href="<% =localdomain %>?grp=/potenza/" class="capitalize">potenza</a><a href="<% =localdomain %>?grp=/reggina/" class="capitalize">reggina</a><a href="<% =localdomain %>?grp=/sampdoria/" class="capitalize">sampdoria</a><a href="<% =localdomain %>?grp=/ternana/" class="capitalize">ternana</a><a href="<% =localdomain %>?grp=/turris/" class="capitalize">turris</a><a href="<% =localdomain %>?grp=/venezia/" class="capitalize">venezia</a>		</div>
		<div>
			<span class="tcc-border">Altri canali</span>
			<a href="<% =localdomain %>?grp=/serie-b/" class="capitalize">serie b</a><a href="<% =localdomain %>?grp=/serie-c/" class="capitalize">serie c</a><a href="<% =localdomain %>?grp=/championsleague/" class="capitalize">champions league</a><a href="<% =localdomain %>?grp=/fantacalcio/" class="capitalize">fantacalcio</a><a href="<% =localdomain %>?grp=/nazionali/" class="capitalize">nazionali</a><a href="<% =localdomain %>?grp=/podcast/" class="capitalize">podcast</a><a href="<% =localdomain %>?grp=/statistiche/" class="capitalize">statistiche</a><a href="<% =localdomain %>?grp=/stazione-di-sosta/" class="capitalize">stazione di sosta</a>		</div>
	</div>
        
</div>
    <div id="content" class="inner centra">
        
        <div id="tcc-head" class=" large center">
	        <div class="bar">
		        <div class="left upper"><a href="<% =localdomain %>?grp=/network/" title="Network">Network</a>
					<a href="<% =localdomain %>?grp=/live-partite/" class="tcc-border-radius tag live" title="Eventi live">Eventi live</a>

					<a href="<% =localdomain %>?grp=/calciomercato/" class="calciomercato" title="Calciomercato h24" style="display:none;">Calciomercato h24</a>
		        </div>
				<div class="right upper">
					<a href="https://www.facebook.com/" target="_blank" rel="nofollow" title="Facebook">
						<span class="facebook" title="Facebook">
                            <img src="img/head-facebook_ico.png" /></span>
					</a>
					<a href="https://www.twitter.com/" target="_blank" rel="nofollow" title="Twitter">
						<span class="twitter" title="Twitter">
                            <img src="img/head-twiter_ico.png" /></span>
					</a>
					<a href="https://www.instagram.com/" target="_blank" rel="nofollow" title="Instagram">
						<span class="instagram" title="Instagram">
                            <img src="img/head-istagram_ico.png" /></span>
					</a>
					<a href="https://www.twitch.tv/" target="_blank" rel="nofollow" title="twitch">
						<span class="twitch">
                            <img src="img/head-twitch_ico.png" /></span>
					</a>
					<a href="<% =localdomain %>?grp=/mobile/#telegram" target="_blank" rel="nofollow" title="Telegram">
						<span class="telegram" title="Telegram">
                            <img src="img/head-telegram_ico.png" /></span>
					</a>

				</div>
	        </div>
        </div>


        <div id="tcc-menu" class="large center">
			<div class="logo">
				<div class="manchette left">
					<div class="tcc-banner manchettes tcc-border-radius">
						<div>
							<a href="<% =localdomain %>?grp=/serie-a/" target="_blank" rel="nofollow">
								<img src="img/bnr-serieA.png" alt="Seria A"/>
							</a>
						</div>
					</div>
                    
				</div>
				<a href="<% =localdomain %>" id="border" class="center tmw none" title="MONDOcalciomercato: notizie di calcio e calciomercato">
					<div id="tcc-logo">
                        <asp:Label ID="Ctcclogo" runat="server" Text=""></asp:Label>
						
					</div>
					<div id="tcc-date"><asp:Label ID="Cdataoggi" runat="server" Text=""></asp:Label></div>
				</a>
				<div class="manchette right">
					<div class="tcc-banner manchettes tcc-border-radius">
						<div>
							<a href="<% =localdomain %>?grp=/calcio-estero/" target="_blank" rel="nofollow">
								<img src="img/bnr-estero.png" alt="Calcio estero"/>
							</a>
						</div>
					</div>
				</div>	
			</div>
			<div id="bar-menu" class="bar-menu">
				<div class="left">
					<span id="panelMenu" class="tmw-font-icon tcc-link" accesskey="m">
                        <img src="img/menu_ico.png" /></span>
					<a href="<% =localdomain %>" class="mv_hp">Home</a>
					<a href="<% =localdomain %>?grp=/serie-a/" class="mv_serie-a">Serie A</a>
					<a href="<% =localdomain %>?grp=/serie-b/" class="mv_serie-b">Serie B</a>
					<a href="<% =localdomain %>?grp=/serie-c/" class="mv_serie-c">Serie C</a>
					<a href="<% =localdomain %>?grp=/calcio-estero/" class="mv_calcio-estero">Calcio Estero</a>
					<a href="<% =localdomain %>?grp=/calendario_classifica/serie_a/" class="mv_calendario_classifica/serie_a">Calendari</a>			
				</div>
				<div class="right search">
					<span id="search-icon" class="tmw-font-icon tcc-link" title="Cerca" accesskey="s">
                        <img src="img/menu_src.png" /></span>
				</div>
			</div>
			<div id="bar-search">
                
			        <input type="hidden" name="action" value="searchform"/>
			        <input name="word" placeholder="Cerca" id="wordsearchform" autocomplete="off" title="Cerca"/>
			        <input type="submit" name="send" value="Cerca" title="Invia" onclick="getserach();"/>
		        
			</div>
		</div>
		<script>
            function getserach() {
                word = document.getElementById('wordsearchform').value;
                
                location.href = "<% =localdomain %>?news=searchform&idword=" + word;
            };

            var mv = document.getElementsByClassName('mv_'+menunav);
            if (mv[0]!==undefined && mv[0]!==null) mv[0].className += " selected";

            var panel  = document.getElementById('tcc-panel');
            var menu   = document.getElementById('panelMenu');
            var search = document.getElementById('search-icon');
            var barsearch = document.getElementById('bar-search');
            var openPanel = function() {
            // chiudo la ricerca (prima posizione)
            if (barsearch.style.display=='block')
            {
                var evObj = document.createEvent('MouseEvents');
                evObj.initMouseEvent('click', true, true, window, 1, 12, 345, 7, 220, false, false, true, false, 0, null);
                search.dispatchEvent(evObj);
            }

            this.parentNode.insertBefore(panel, this.nextSibling);
            var bar = document.getElementById('bar-menu');
            panel.style.left = Math.round(bar.offsetLeft)+'px';
            panel.style.display = (panel.style.display=='none' || panel.style.display=='') ? 'block' : 'none'; 
            menu.classList.toggle('menu');
            menu.classList.toggle('close');

            bar.classList.toggle('no-radius-bottom');
            };
            menu.addEventListener('click', openPanel, false);


            var openBarsearch = function(){
            // chiudo il menu (prima posizione)
            if (panel.style.display == 'block')
                    
            {
                var evObj = document.createEvent('MouseEvents');
                evObj.initMouseEvent('click', true, true, window, 1, 12, 345, 7, 220, false, false, true, false, 0, null );
                menu.dispatchEvent(evObj);
            }
            barsearch.style.display = (barsearch.style.display=='' || barsearch.style.display=='none') ? 'block' : 'none';
            document.getElementById('wordsearchform').focus();

            search.classList.toggle('search');
            search.classList.toggle('close');
            };
            search.addEventListener('click', openBarsearch, false);

            document.getElementById("wordsearchform").value = word;
            if (azione=='searchform' && barsearch.style.display!='block')
            {
                var evObj = document.createEvent('MouseEvents');
                evObj.initMouseEvent('click', true, true, window, 1, 12, 345, 7, 220, false, false, true, false, 0, null );
                search.dispatchEvent(evObj);
            }

            var date = document.getElementById('tcc-date');
            date.innerHTML = now;

            // CANALE o ARCHIVIO
            var border = document.getElementById("border");
            if (squadra!='' || archivio)
            {
            var txt = (archivio) ? 'archivio' : 'Canale TMW';
                txt = (squadra=='media') ? 'Media' : txt;
            var span = document.createElement("span");
                span.className = "canale upper tcc-label tcc-border-radius "+squadra;
                span.innerHTML = txt;
            date.insertBefore(span, null);
            border.classList.add(squadra);
            var logo = document.getElementById('tcc-logo');
            if (squadra!='media') logo.innerHTML = squadra.replace(/-/gi, ' ').replace(/_/gi, ' ');
            }
            else border.classList.add("none");
        </script>


		<div class="teams center" style="margin:0.5em auto;">
			<a href="<% =localdomain %>?grp=/atalanta/" class="s_atalanta" title="Atalanta"></a>
			<a href="<% =localdomain %>?grp=/bologna/" class="s_bologna" title="Bologna"></a>
			<a href="<% =localdomain %>?grp=/cagliari/" class="s_cagliari" title="Cagliari"></a>
			<a href="<% =localdomain %>?grp=/empoli/" class="s_empoli" title="Empoli"></a>
			<a href="<% =localdomain %>?grp=/fiorentina/" class="s_fiorentina" title="Fiorentina"></a>
			<a href="<% =localdomain %>?grp=/frosinone/" class="s_frosinone" title="Frosinone"></a>
			<a href="<% =localdomain %>?grp=/genoa/" class="s_genoa" title="Genoa"></a>
			<a href="<% =localdomain %>?grp=/hellasverona/" class="s_hellasverona" title="Hellas Verona"></a>
			<a href="<% =localdomain %>?grp=/inter/" class="s_inter" title="Inter"></a>
			<a href="<% =localdomain %>?grp=/juventus/" class="s_juventus" title="Juventus"></a>
			<a href="<% =localdomain %>?grp=/lazio/" class="s_lazio" title="Lazio"></a>
			<a href="<% =localdomain %>?grp=/lecce/" class="s_lecce" title="Lecce"></a>
			<a href="<% =localdomain %>?grp=/milan/" class="s_milan" title="Milan"></a>
			<a href="<% =localdomain %>?grp=/monza/" class="s_monza" title="Monza"></a>
			<a href="<% =localdomain %>?grp=/napoli/" class="s_napoli" title="Napoli"></a>
			<a href="<% =localdomain %>?grp=/roma/" class="s_roma" title="Roma"></a>
			<a href="<% =localdomain %>?grp=/salernitana/" class="s_salernitana" title="Salernitana"></a>
			<a href="<% =localdomain %>?grp=/sassuolo/" class="s_sassuolo" title="Sassuolo"></a>
			<a href="<% =localdomain %>?grp=/torino/" class="s_torino" title="Torino"></a>
			<a href="<% =localdomain %>?grp=/udinese/" class="s_udinese" title="Udinese"></a>
		</div>

        <div id="tcc-body">
            <asp:Label ID="Lbtccpage" runat="server" Text="" ></asp:Label>
            <div class="tcc-screen" >
                <asp:Label ID="newsbanner" runat="server" Text="" ></asp:Label>
            </div>
            <div id="tcc-home" class="home sticky-parent">
                <div class="sx">
   
                  
                        <asp:Label ID="newslista" runat="server" Text="" ></asp:Label>
        
                </div>
                <div class="dx">
					<asp:Label ID="lbdivdx" runat="server" Text="" ></asp:Label>
                </div>
            </div>
        





        </div>
    
    </div>	
    <div class="inner centra">
                <div id="tcc-foot" class="footer">
	            <div class="center">
		        <a href="<% =localdomain %>"><img src="img/foot-logo.png" data-src="img/foot-logo.png" alt="MONDOmercatomercato: notizie di calcio e calciomercato"/></a>
		            <hr />

	        </div>
	        <div class="center">
		        <div class="menu upper">
			       

			        <a href="<% =localdomain %>?grp=/privacy-policy/" title="Privacy Policy" style="display:none;">Privacy Policy</a><br/>
			        <a id="displayConsentUiLink" href="#">Consenso Cookie</a><br>
			        <a href="<% =mobiledomain %>">VERSIONE MOBILE</a>
						<script>document.getElementById('displayConsentUiLink').addEventListener('click', function (event) { event.preventDefault(); window.__lxG__consent__.showConsent(); }, false);</script>
		        </div>
	        </div>

            </div>

    </div>
</body>
</html>
