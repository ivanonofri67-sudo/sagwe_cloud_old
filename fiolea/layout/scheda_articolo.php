<?php




	$id=$prodotto['id'];
	
	if (($prodotto['sito']==1) OR ($_SESSION['s_type']=="admin")):	
		
		echo "<div id=\"articolo\">";
		if (($_GET['type']!="f")):
			echo "<div id=\"scheda_immagine_articolo\">";
			if (is_file("public/prodotti/$prodotto[id]/img/$prodotto[immagine]")):
				echo "<a href=\"public/prodotti/$id/img/".$prodotto['immagine']."\" rel=\"lightbox-cats4\" class=\"lightbox\">";
				echo "<img src=\"public/prodotti/$id/img/".$prodotto['immagine']."\" class=\"img100\"></a>";
				$direct="public/prodotti/$id/img";
				if ($dir = @opendir($direct)):
					while (($file = readdir($dir)) !== false):
						if ((is_file("$direct/$file")) AND ( $file!=".DS_Store")  AND ( $file!=$prodotto['immagine'])):
							echo "<a href=\"public/prodotti/$id/img/$file\" rel=\"lightbox-cats4\" class=\"lightbox\">";
							echo "<img src=\"public/prodotti/$id/img/$file\" width=24%></a>";
						endif;
					endwhile;		
				endif;
			else:
				echo "<img src=\"$tema/immagini/noimage.jpg\">";
	
			endif;
		
			echo "</div>";
		endif;
	
		if ($prodotto['sito']!=1) :	
			echo "*** Articolo nascosto ***";
		endif;

			
			echo "<br><font class=\"titolo\">";
			lingua ($prodotto['titolo'], $_SESSION['s_lingua']);

            echo "<br></font><br><br>";
			
			if($prodotto[dimensione]>0): echo "($prodotto[dimensione] $prodotto[um]  )"; endif;


			echo "<font class=\"testo\">"; 
			lingua ($prodotto['testo'], $_SESSION['s_lingua']);
			echo "<br></font>";
			
			$valid=str_replace(" ","_",$prodotto['cod']);


        	if ($_SESSION['s_type']=="admin"):
		
				echo "<a href=\"admin.php?act=art&op=new&id=$id&modifica=ok\" class=\"adbott\"> Modifica </a>";
				echo "<a href=\"admin.php?act=art&op=er&id=$id\" class=\"adbott\"> Elimina </a>";
			endif;
echo "<br><br>";
//========================================================================================================================


if ($prodotto[vendita]==1):


		echo "<table  width=67% cellspacing=0>";
		if (($_SESSION['s_login']==$_SESSION['s_nomeutente']."-loggato") OR ($setting_utente['prezzi']==1)):
			if ($setting_utente['carrello']==1):
				$sottopr=mysql_query("SELECT * FROM sottoarticoli WHERE id=$id ");
				while ($sp=mysql_fetch_array($sottopr)):
 					echo "<tr><td>".$sp['codice']."</td><td width=\"220px\"><strong>".$sp['descrizione']."</strong></td><td>$setting_utente[var1]:</td><td><b>".$sp['var1']."</b></td><td>$setting_utente[var2]: ";
					include('./layout/gestione_variabili.php');
					echo "</td></tr>";
					
				endwhile;
			endif;
		endif;
		echo "</table>";
endif;

//========================================================================================================================



		echo "</div>";    

endif;
?>