<?php

if ($_GET['grp']):
		$gruppo=$_GET['grp'];
		$anche="AND pagina=$gruppo ";
		$nct=0;
		include('vocimenu_corpo.php');		

else:

	if ($_GET['nct']):
		$nct=$_GET['nct'];
		$anche="";
			include('vocimenu_corpo.php');

    else:

	if (($_GET['pag']!="prodotti") AND ($_GET['art'])):
		$art=$_GET['art'];
		$elenco1="SELECT * FROM articoli WHERE id=$art;" ;
		$elenco=mysql_query($elenco1);
			$prodotto=mysql_fetch_array($elenco);
			include ("$tema/scheda_articolo.php");
			
	else:
		$nct=0;


       // $home=mysql_fetch_array(mysql_query("SELECT * FROM articoli WHERE id=1 LIMIT 0,1"));

	//	echo "<img src=\"public/prodotti/1/img/".$home['immagine']."\" class=\"img_home\">";



   //     echo "<font class=\"testo_home\">";
	//	lingua($home[testo], $_SESSION['s_lingua']);
		
   //     echo "</font>";
		
		include ("slider\slimhome.html");
		
		
         	if ($_SESSION['s_type']=="admin"):
            
				echo "<hr><a href=\"admin.php?act=art&op=new&id=1&modifica=ok\" class=\"adbott\">Modifica </a>";
				echo "<a href=\"admin.php?act=art&op=er&id=1\" class=\"adbott\"> Elimina </a><hr>";
			endif;

       endif;
endif;
endif;


?>
