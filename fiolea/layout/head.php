<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>

<link rel="shortcut icon" href="favicon.ico">
<link rel="icon" href="favicon.ico">
<?php
$titolo_sito=$dati_utente['nome'];
$root="";

$iconacarrello="<img src=\"immagini/carrello.jpg\" border=0>";

?>

<title><?php echo "$titolo_sito" ?></title
										   >
<meta name="title" content=" <?php echo "$sito $proprietario" ?> " >
<meta name="description" content=" <?php echo "$descrizione_sito" ?> " >
<meta name="keywords" content=" <?php echo "$keyword_sito" ?> " >
<meta name="author" content="il sito.com">
<meta name="copyright" content="il sito.com">
<meta http-equiv="Reply-to" content="  ">
<meta http-equiv="content-language" content="IT">
	
<meta http-equiv="Content-Type" content="text/html; charset=latin1"> 
<meta name="ROBOTS" content="all">
<meta name="creation_Date" content="05/22/2013">
<meta name="revisit-after" content="7 days">
	
<link href='http://fonts.googleapis.com/css?family=Karma' rel='stylesheet' type='text/css'>
<link href='http://fonts.googleapis.com/css?family=Jura:600' rel='stylesheet' type='text/css'>
<link href='http://fonts.googleapis.com/css?family=Ubuntu+Condensed' rel='stylesheet' type='text/css'>


<script type="text/javascript" src="http://code.jquery.com/jquery-1.6.2.min.js"></script>
<?php
		echo "<script type=\"text/javascript\" src=\"$tema/js1/js/slimbox2.js\"></script>";
		echo "<link rel=\"stylesheet\" href=\"$tema/js1/css/slimbox2.css\" type=\"text/css\" />";
?>		


<style type="text/css">
@import url(style.css);
<?php  echo "@import url($tema/scheda_articolo.css);"; ?>
</style>
</head>
<body>