<?php
	


	if ($_GET['act']=="LOGOUT"): 
		unset($_SESSION['s_login']);
		unset($_SESSION['s_id']);
		unset($_SESSION['s_type']);
		unset($_SESSION['s_nomeutente']);
		unset($_SESSION['s_listino']);
	endif;
    

if ((strlen($_POST['user'])>=2) AND (strlen($_POST['pass'])>=2)):
	$utente   = $_POST['user'];
	$password = $_POST['pass'];
    
	$cercautenti=mysql_query("SELECT * FROM ".$pref."utente WHERE user='$utente' AND password='$password' AND attivo=1");
	if ($log_utente=mysql_fetch_array($cercautenti)):
		$_SESSION['s_login']=$log_utente['nome']."-loggato";
		$_SESSION['s_id']=$log_utente['id'];
		$_SESSION['s_type']="$log_utente[accesso]";
		$_SESSION['s_nomeutente']=$log_utente['nome'];
		$_SESSION['s_listino']=$log_utente['listino'];
	endif;
endif;



		echo "<div id=\"headlog\">";
		if (!$_SESSION['s_login']):		

			echo "<form action=\"$PHP_SELF\" method=\"POST\" class=\"login2\"> ";
			echo " Login: <input type=\"text\" name=\"user\" class=\"login2\"> | ";		
			echo " Password: <input type=\"password\" name=\"pass\" class=\"login2\">  ";


			echo "<input type=\"submit\" value=\">>\" class=\"bottone\"> | ";	
				echo "<a href=\"?pag=newcli\">REGISTRAZIONE</a><br>";

			echo "</form>";

		endif;
		echo "</div>";

?>