<?php

	echo "<div id=\"contfooter\"><center>";
	echo "<div id=\"footer\">";
	echo "<div id=\"posizione\">";
	
	
	@include ($tema.'/piede.php');
	
		echo "<div id=\"space1\">";
			echo "<img src=\"$tema/immagini/loghino.png\" height=\"25px\" class=\"fl\"> <h1>".$dati_utente['nome']."</h1>";
			echo "<b>".$dati_utente['indirizzo']."</b> ";
			echo "<b>".$dati_utente['cap']."</b> ";
			echo "<b>".$dati_utente['citta']."</b> ";
			echo "<br>Tel.: <b>".$dati_utente['tel']."</b><br> ";
			echo "<b>".$dati_utente['mail']."</b><br>";
			echo "<b>".$dati_utente['piva']."</b><br>";
		echo "</div>";
				
		echo "<div id=\"space2\"> ";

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
						if ($_SESSION['s_login']):		
							echo "<a href=\"admin.php\">Benvenuto<br> ".$_SESSION['s_nomeutente']."<br> <i>$area_admin</i></a>";
							echo "<br><a href=\"index.php?act=LOGOUT\"> LOGOUT</a>";
						else:
							echo "<center><form action=\"$PHP_SELF\" method=\"POST\" class=\"login1\">";
							echo "<img src=\"$tema/immagini/user.png\"><input type=\"text\" name=\"user\" class=\"login1\"><br>";		
							echo "<img src=\"$tema/immagini/pass.png\"><input type=\"password\" name=\"pass\" class=\"login1\"><br>";
			
							echo "<input type=\"submit\" value=\"Login\" class=\"bottone\"><br></center></form>";	
				
				
							if ($setting_utente['registrazione']==1):
								echo "<a href=\"index.php?pag=newcli\">Nuovo utente</a><br>";
							endif;
				
				
						endif;
						echo "</div>";



		echo "</div>";


		echo "<div id=\"space3\">";

			include("$tema/menu4.php");

		echo "</div>";

	echo "</div>";
	echo "</div></center>";
	echo "</div>";


?>