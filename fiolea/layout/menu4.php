<?php

        echo "<div id=\"margl\">";


	if ($_SESSION['s_login']==$_SESSION['s_nomeutente']."-loggato"):
		echo "<strong>COMMERCE<hr>&raquo; <a href=\"index.php?pag=compra\">Carrello</a><br>";
		echo "&raquo; <a href=\"index.php?pag=compra&storico=1\">Storico Ordini</a></strong><hr>";
	endif;

        $menu4=mysql_query("SELECT * FROM articoli WHERE codcat=4");
        while ($m4=mysql_fetch_array($menu4)):
                if (($m4['sito']==1)):
                        echo "<a href=\"index.php?pag=scheda&type=f&art=".$m4['id']."\">";
						lingua($m4['titolo'], $_SESSION['s_lingua']);
						echo "</a><br>";
                else:
					if ($_SESSION['s_type']=="admin"):
						echo "<a href=\"index.php?pag=scheda&type=f&art=".$m4['id']."\">**".$m4['titolo']."**</a><br>";
					endif;
			endif;
        endwhile;

        echo "</div>";      
?>