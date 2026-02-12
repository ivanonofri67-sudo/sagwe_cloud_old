<?php

    $db_name="CMS2.0_fiolea2";
    
    $acc_db=@mysql_connect('localhost', 'root', '');
    if (!$acc_db):
            $acc_db=@mysql_connect('localhost:8889', 'root', 'root');
			$tema="layout";
			$admin="../gv_admin/";
			$pref="";
    endif;



    if (!$acc_db):
	// ea13olea17
		$acc_db=@mysql_connect('mysql.fiolea.com', 'fio62ea25', 'ea13olea17');
		$db_name="Sql4581ea";

    $tema="layout";
    $admin="gv_admin/";
	$pref="";
    endif;

    $result=mysql_select_db($db_name, $acc_db);

    $dati_utente=mysql_fetch_array(mysql_query("SELECT * FROM utente WHERE id=1 "));
    $settaggioid=3;
    $setting_utente=mysql_fetch_array(mysql_query("SELECT * FROM settings WHERE id=$settaggioid"));
    


$numlingue=3;
$lingua[0]="ITALIANO";
$lingua[1]="INGLESE";
$lingua[2]="FRANCESE";

$usermail2="commercio.fiolea@gmail.com";

if (!$_SESSION['s_lingua']): $_SESSION['s_lingua']=0; endif;

if (strlen($_GET['lingua'])>0):
	$_SESSION['s_lingua']=$_GET['lingua'];
endif;

$ln=$_SESSION['s_lingua'];


?>
