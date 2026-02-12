<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AjaxPage1.aspx.cs" Inherits="AjaxPage1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <link href="css/style.css" rel="stylesheet" type="text/css"/>
    <script src="js/jquery-1.10.2.js"></script>
</head>
<script type="text/javascript"> 
    $(document).ready(function () {
        

        animateslider("+");


    });
</script>
<body>
    <form id="form1" runat="server">

        <div id="slider" style="position: absolute; top: 150px;height: 525px; width: 100%;">
            <div id="slider2" style="display:none; position:absolute;height: 100%; width: 100%;background-size: cover; background-image: url('images/bg2.jpg'); background-repeat: no-repeat;">
                <div id="slidertxt2" style="display:none; position: absolute;top: 100px; left:300px;"><img src="images/slidetxt1.png" /></div>
            </div>
            <div id="slider3" style="display:none; position: absolute;height: 100%; width: 100%;background-size: cover; background-image: url('images/bg3.jpg'); background-repeat: no-repeat;">
                <div id="slidertxt3" style="display:none; position: absolute;top: 100px; left:300px;"><img src="images/slidetxt1.png" /></div>
            </div>
            <div id="slider4" style="display:none; position: absolute;height: 100%; width: 100%;background-size: cover; background-image: url('images/bg4.jpg'); background-repeat: no-repeat;">
                <div id="slidertxt4" style="display:none; position: absolute;top: 100px; left:300px;"><img src="images/slidetxt1.png" /></div>
            </div>
            <div id="slider1" style="display:none; position: absolute;height: 100%; width: 100%;background-size: cover; background-image: url('images/bg1.jpg'); background-repeat: no-repeat;">
                <div id="slidertxt1" style="display:none; position: absolute;top: 100px; left:300px;"><img src="images/slidetxt1.png" /></div>
            </div>
            <div id="sliderarrowsx" onclick="animateslider('-');" style="position: absolute;top: 250px; left:20px; height: 32px; width: 32px; background-image: url('images/arrowsx.gif'); background-repeat: no-repeat; cursor: pointer"></div>
            <div id="sliderarrowdx" onclick="animateslider('+');" style="position: absolute;top: 250px; right:20px; height: 32px; width: 32px; background-image: url('images/arrowdx.gif'); background-repeat: no-repeat; cursor: pointer"></div>
            <div style="position: absolute;bottom: 0px; right:40px; left:100px; height: 50px; background-color:black;opacity:0.3" ></div>
            <div style="position: absolute;bottom: 20px; left:110px; font-family: Arial; font-size: large; color: #FFFFFF;" >Benvenuto ad Edera Giardini</div>
            <div style="position: absolute;bottom: 20px; right:150px; font-family: Arial; font-size: large; color: #FFFFFF;" >Visita la nostra pagina</div>
            <div class="tastofacebook"></div>


        </div>
        <div style="position: absolute;top: 780px; width: 100%; height: 30px; background-image: url('images/sf_lineaombra.jpg');" ></div>
        <div style="position: absolute;top: 678px; right:390px; width: 20px; height: 135px; background-image: url('images/sf_lineaombrasx.jpg');" ></div>
        <div style="position: absolute;top: 678px; right:70px; width: 320px; height: 135px; background-image: url('images/sf_lineaombrace.jpg');" ></div>
        <div style="position: absolute;top: 678px; right:50px; width: 20px; height: 135px; background-image: url('images/sf_lineaombradx.jpg');" ></div>
        <div style="position: absolute;top: 700px; right:70px; cursor: pointer;" ><img src="images/contatti1.jpg" /></div>

        <div style="position: absolute;top: 700px;left:50px;right:10px; text-align: justify;" >
            <strong style="color: #008000; font-weight: bold">La ditta EDERA</strong>
            <br /> Servizi di realizzazione e mantenimento giardini e sistemi di irrigazioni.
            <br /> Passione e amore verso la natura sono la nostra garazia.
        </div>
        <div style="position: absolute;top: 820px;left:50px;width:25%; text-align: justify;" >
            <span style="color: #339966;font-weight: bold""><img style="margin: 0.5em 0.7em;display: inline;float: left;" src="images/arbor.png" alt="arbor" width="44" height="44" />La ditta EDERA</span>
            <br />nasce per il nostro amore verso la natura,  che insieme alle necessità  dei nostri clienti riesce a  consegnare  giardini unici e di grande fascino dove trascorrere i vostri momenti di relax immersi nel verde.
        </div>
        <div style="position: absolute;top: 820px;left:35%;width:25%; text-align: justify;" >
            <span style="color: #339966;font-weight: bold""><img style="margin: 0.5em 0.7em;display: inline;float: left;" src="images/irrigation.png" alt="arbor" width="44" height="44" />La precisione</span>
            <br />unita all'esperienza con il supporto della tecnologia che spazia dalla progettazione più classica (utilizzando materiali e complementi di ultima generazione) alla nostra lavorazione artigianale, pongono le basi per ottenere un risultato destinato a durare nel tempo.
            <br />Ci occupiamo della cura e manutenzione del  Vostro giardino a 360°: progettazione, realizzazione e manutenzione. Inoltre curiamo giardini, terrazzi, aree verdi private e pubbliche e parchi già esistenti.
        </div>
        <div style="position: absolute;top: 820px;left:66%;width:25%; text-align: justify;" >
            <span style="color: #339966;font-weight: bold""><img style="margin: 0.5em 0.7em;display: inline;float: left;" src="images/landscape.png" alt="arbor" width="44" height="44" />Partendo da sopralluoghi </span>
            <br />e preventivi gratuiti, con cura dei minimi dettagli, effettuiamo  attenti sopraluoghi  della zona su cui intervenire e attraverso la collaborazione di agronomi e paesaggisti riusciamo a rendere i nostri clienti felici e soddisfatti con interventi professionali,  rapidi, sicuri ed economicamente vantaggiosi.
            <br />Grazie all'esperienza acquisita nel tempo siamo  in grado di offrire soluzioni personalizzate per soddisfare ogni tipo di esigenza.
        </div>
        <div style="position: absolute;top: 1050px; width: 100%; height: 135px; background-image: url('images/sf_lineaombrace.jpg');" ></div>
        <div style="position: absolute;top: 1100px; width: 100%; left:40px; font-weight: 700;" >COSA DICONO DI NOI</div>
        <div style="position: absolute;top: 1140px; width: 100%; left:40px;" >Alcune delle recensioni che abbiamo ricevuto:</div>

        <div style="position: absolute;top: 1180px; left:40px; vertical-align: top;" ><img src="images/ditook.jpg" /></div>        
        <div style="position: absolute;top: 1180px; left:100px; vertical-align: top;" ><img src="images/5stelle.png" /></div>        
        <div style="position: absolute;top: 1210px; width: 800px; left:100px;" >Ottima azienda, veloce, seria e decisamente preparata. Il Lavoro è stato pulito e veloce. Non potevo scegliere di meglio.<br /><strong style="font-style: italic;">Roberto Rizzo</strong></div> 
        
        <div style="position: absolute;top: 1260px; left:40px; vertical-align: top;" ><img src="images/ditook.jpg" /></div>        
        <div style="position: absolute;top: 1260px; left:100px; vertical-align: top;" ><img src="images/5stelle.png" /></div>        
        <div style="position: absolute;top: 1290px; width: 800px; left:100px;" >Dovevo effettuare un lavoro di normale mautenzione al mio giardino, ma vedendo come lavoravano ho deciso di effettuare lavori decisamente più impegnativi. Risultato eccezionale.<br /><strong style="font-style: italic;">Gianluca Reineri</strong></div>
        
        <div style="position: absolute;top: 1340px; left:40px; vertical-align: top;" ><img src="images/ditook.jpg" /></div>        
        <div style="position: absolute;top: 1340px; left:100px; vertical-align: top;" ><img src="images/5stelle.png" /></div>        
        <div style="position: absolute;top: 1370px; width: 800px; left:100px;" >Disponibilità e cordialità, un piacere vederli lavorare.<br /><strong style="font-style: italic;">Rino Lauteri</strong></div>

        <div style="position: absolute;top: 1420px; left:40px; vertical-align: top;" ><img src="images/ditook.jpg" /></div>        
        <div style="position: absolute;top: 1420px; left:100px; vertical-align: top;" ><img src="images/5stelle.png" /></div>        
        <div style="position: absolute;top: 1450px; width: 800px; left:100px;" >Ottimi in tutto, felicissima di avervi trovato.<br /><strong style="font-style: italic;">Maria Liboni</strong></div>

        <div style="position: absolute;top: 1500px; width: 100%; height: 30px; background-image: url('images/sf_lineaombra.jpg');" ></div>
        <div style="position: absolute;top: 1550px; width: 100%; height: 30px; background-color: #000000;color:white; text-align: left; vertical-align: middle; padding: 10px;" >
            Design by : work line
            <div style="position: absolute;top: 10px; right: 100px; font-size: small;" >Numero Visite : <asp:Label ID="LBvisite" runat="server" Text="0"></asp:Label></div>
        </div>

    </form>
</body>
</html>
