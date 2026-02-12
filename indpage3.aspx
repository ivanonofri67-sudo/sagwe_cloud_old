<%@ Page Language="VB" AutoEventWireup="false" CodeFile="indpage3.aspx.vb" Inherits="indpage3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div style="background-position-y: -200px;overflow: hidden; background-image: url('sagimg/contatti.jpg'); background-repeat: no-repeat; width: 100%; height: 400px">
            <div class="divfixtxbig" style="color: white;">
                Contattaci, siamo a tua disposizione<br/>
            </div>

        </div>
        <div class="divcontariv">
            Sei un Riveditore IT ?<br />
            <div class="divcontarivlink">Area informazione riventitore</div>

        </div>        
        <div style="position:absolute; padding: 20px; width:100%; top:440px; left:30px; height:1050px; font-size: x-large;">
            <div class="divfixrowdescriga" style="width: 500px; font-size: x-large;">
                Aggiornamenti sempre attivi senza necessità di download. Martenimento sempre rivolto verso l'innovazione dei prodotti.
            </div>
            <div class="divfixrowdescriga" style="width: 500px; font-size: x-large;">
                Assistenza e disponibilità diretta e veloce.  
            </div>
        </div>
        <div class="divcontablu">
            Sei un'Azienda o un Professionista? Compila il form per essere ricontattato, riceverai tutte le informazioni necessarie.
            <div class="divcontablulinea"></div>
            <div class="divcontalabel">Nome
                <input class="inputconta" id="TXcontanome" type="text" />
            </div>
            <div class="divcontalabel" >Cognome
                <input class="inputconta" id="TXcontacognome" type="text" />
            </div>
            <div class="divcontalabel" >Email
                <input class="inputconta" id="TXcontaemail" type="text" />
            </div>
            <div class="divcontalabel" >Nome dell'azienda (Ragione Sociale)
                <input class="inputconta" id="TXcontaazienda" type="text" />
            </div>
            <div class="divcontalabel" >Indirizzo
                <input class="inputconta" id="TXcontaindirizzo" type="text" />
            </div>
            <div class="divcontalabel" >Città
                <input class="inputconta" id="TXcontacitta" type="text" />
            </div>
            <div class="divcontalabel" style="width:150px; float:left;">Provincia
                <input class="inputconta" id="TXcontaprovincia" type="text" />
            </div>
            <div class="divcontalabel"  style="width:190px; float:left;margin-left:40px;">CAP
                <input class="inputconta" id="TXcontaCAP" type="text" />
            </div>
            <div class="divcontalabel" >Telefono
                <input class="inputconta" id="TXcontatelefono" type="text" />
            </div>
            <div class="divcontalabel" >La tua Richiesta
                <input class="inputconta" id="TXcontarichiesta" type="text" />
            </div>
            <div class="divcontalabel" style="font-size: medium">
                <input id="Chcontaprivacy" type="checkbox" />Acconsento al trattamento dei miei dati personali
            </div>
            <div class="divcontalabel" style="font-size: medium">
                <div id="esitocontatto" style="width:150px; font-weight: bold; color: #FF0000; display: none;">Richiesta inviata</div>
            </div>
            <div class="divcontalabel" style="font-size: medium">
                <div class="button" style="width:380px;" onclick="emailsend();">Invia richiesta</div>
            </div>


        </div>
    </form>
</body>
</html>
