<?php  session_start();
	include ('accessdb.php');
	include ('contenuti/funzioni.php');
	include($tema.'/head.php');

//	@include('admin/controllisuperadmin.php');
	echo "<div id=\"posizione\">";
	echo "<div id=\"fondopagina1\">";


		include($tema.'/header.php');


		
	switch (@$_GET['pag']):
		case "offerte":		include('contenuti/offerte.php');		break;
		case "dovesiamo":	include("$tema/dovesiamo.php");			break;
		case "contatti":	include("$tema/mail.php");				break;
		case "compra":		include('commerce/carrello.php');		break;
		case "newcli":		include($tema.'/dati_utente.php');		break;
		case "listino":		include('contenuti/listino.php');		break;
		case "storico": 	include('contenuti/storico.php');		break;
		case "privacy": 	include('contenuti/privacy.php');		break;

		case "prodotti":
		include('contenuti/prodotti.php');
		break;

		default: 	include('contenuti/prodotti.php');

	endswitch;
	

	echo "</div>";
	echo "</div>";
		include ('piede.php');


		
?>


<script language=JavaScript type="text/javascript">

//Disable right mouse click Script

var message="Copyright Fiolea";

///////////////////////////////////
function clickIE4(){
if (event.button==2){
alert(message);
return false;
}
}

function clickNS4(e){
if (document.layers||document.getElementById&&!document.all){
if (e.which==2||e.which==3){
alert(message);
return false;
}
}
}

if (document.layers){
document.captureEvents(Event.MOUSEDOWN);
document.onmousedown=clickNS4;
}
else if (document.all&&!document.getElementById){
document.onmousedown=clickIE4;
}

document.oncontextmenu=new Function("alert(message);return false")

</script>

	<script src="cookie/cookiechoices.js"></script>
<script>
  document.addEventListener('DOMContentLoaded', function(event) {
    cookieChoices.showCookieConsentDialog("Questo sito utilizza cookie di profilazione. Continuando a navigare nel sito, acconsenti all'uso dei cookie.",
        'OK' , 'Leggi cookie policy', 'cookie/cookie.php');
  });
</script>



</body>
</html>
