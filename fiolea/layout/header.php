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


	echo "<div id=\"header\" >";	
		echo "<a href=\"index.php\"><img id=\"logoimg\" src=\"$tema/immagini/logo.png\" style=\"float: left;\"></a>";
   	
	
	echo "<div id=\"lingua\">";

		if ($_SESSION['s_login']):	echo "<a href=\"?pag=compra\"><img src=\"./layout/immagini/carrello.gif\" height=\"25px\"></a>"; endif;

		for ($lin=0; $lin<$numlingue; $lin++):
			if ($lin==$_SESSION['s_lingua']):
				echo "<a href=\"?lingua=".$lin."\"><img src=\"lingua/".$lingua[$lin].".png\" class=\"selected\"></a>";	
			else:
				echo "<a href=\"?lingua=".$lin."\"><img src=\"lingua/".$lingua[$lin].".png\"></a>";
			endif;
		endfor; 	
		echo "</div>";
			include('./layout/login2.php');




echo "<div id=\"menu_alto\">";
		$gruppi=mysql_query("SELECT * FROM gruppi WHERE tipo='p' AND (cd=$settaggioid OR cd=0) order by ordine");
		while ($grp=mysql_fetch_array($gruppi)):
            echo "<a href=\"?grp=".$grp['id']."\">";
            echo "<b>".$grp['descrizione']."</b>";
            echo "</a> ";
		endwhile;
echo "</div>";



// LINGUE


	echo "</div>";
	
//if (($_GET['grp'])  OR ($_GET['pag'])  OR ($_GET['id'])):
//	include ('slider\slimhome.html');
// endif;



?>
