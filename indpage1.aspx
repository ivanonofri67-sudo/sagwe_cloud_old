<%@ Page Language="VB" AutoEventWireup="false" CodeFile="indpage1.aspx.vb" Inherits="indpage1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div id="divslimtop">
            <div id="divslim">
                <div class="divslimphmax" style="background-image: url('sagimg/prese1.jpg'); left:0px;">
                    <div class="divslimtxtbig" style="top:80px;left:40px;">
                        CondoSag software per amministratori condomini<br/>
                    </div>
                    <div class="divslimtxtmin" style="top:220px;left:40px;">
                        Sfrutta tutte le potenzialità CLOUD con il massimo della semplicità<br/>
                    </div>
                    <div class="button" style="top:320px;left:40px;">Scopri come</div>

                </div>
                <div class="divslimphmax" style="background-image: url('sagimg/prese2.jpg'); left:2000px;">
                    <div class="divslimtxtbig" style="top:80px;left:40px;">
                        GestiSag software gestionale per piccole e medie imprese<br/>
                    </div>
                    <div class="divslimtxtmin" style="top:220px;left:40px;">
                        Completamente online gestisce : clienti, fornitori, magazzino, Conti correnti, ecc..<br/>
                    </div>
                    <div class="button" style="top:320px;left:40px;">Scopri come</div>
                </div>
                <div class="divslimphmax" style="background-image: url('sagimg/prese3.jpg'); left:4000px;">
                    <div class="divslimtxtbig" style="top:80px;left:40px;">
                        WEB BUILD<br/>
                    </div>
                    <div class="divslimtxtmin" style="top:220px;left:40px;">
                        Creazione siti personalizzati statici e dinamici<br/>
                    </div>
            
                </div>

            </div>
        </div>
        <div class="divtumb" style="left: 40px; top: 500px;">
            <div id="prestumb1" class="divbottumb" style="left: 0px; background-image: url('sagimg/prese1tumb.png');" onclick="animateslidermanu(1);"></div>
            <div id="prestumb2" class="divbottumb" style="left: 80px; background-image: url('sagimg/prese2tumb.png');" onclick="animateslidermanu(2);"></div>
            <div id="prestumb3" class="divbottumb" style="left: 160px; background-image: url('sagimg/prese3tumb.png');" onclick="animateslidermanu(3);"></div>
        </div>
        <div class="divtumbnav" style="left: 50%; top: 580px; text-align: center;">
            <div id="presbuttumb1" class="divbottumbnav" style="left: 0px;" onclick="animateslidermanu(1);"></div>
            <div id="presbuttumb2" class="divbottumbnav" style="left: 30px;" onclick="animateslidermanu(2);"></div>
            <div id="presbuttumb3" class="divbottumbnav" style="left: 60px;" onclick="animateslidermanu(3);"></div>
        </div>

        <div style="position:absolute; top: 630px; width: 100%; height: 40px; background-color: #FFFFFF;opacity:0.8;box-shadow: 0 0 10px rgba(0,0,0,0.4);"></div>
        <div style="position:absolute; top: 670px; width: 100%; height: 150px;text-align: center; padding: 20px 0; background: linear-gradient(to bottom, #005280 0, #007dc3 3%, #006299 72%);">
            <div class="tabella">
                <div class="riga">
                    <div class="colonna txt-shadow" style="">
                        <div class="txt-colonna">Entra in contatto</div>
                        <div class="txt_min"><div class="txt_minele">Contattaci</div></div>
                        <div class="txt_min"><div class="txt_minele">Collabora con noi</div></div>
                    </div>
                    <div class="colonna txt-shadow">
                        <div class="txt-colonna">Supporto e formazione</div>
                        <div class="txt_min"><div class="txt_minele">Supporto Clienti</div></div>
                        <div class="txt_min"><div class="txt_minele">Formazione</div></div>
                        <div class="txt_min"><div class="txt_minele">Manuali</div></div>
                    </div>
                    <div class="colonna txt-shadow">
                        <div class="txt-colonna">Progetti</div>
                        <div class="txt_min">
                            <div class="txt_minele" style="float:left;" onclick="nav_click(21)">Gestisag</div>
                            <div class="txt_minele" >Condosag</div>
                        </div>
                        <div class="txt_min"><div class="txt_minele">Autosag</div></div>
                        <div class="txt_min"><div class="txt_minele">Ristosag</div></div>
                    </div>

                    <div class="colonna txt-shadow">
                        <div class="txt-colonna">Link alternativi</div>
                        <div class="txt_min"><div class="txt_minele" onclick="nav_click(51)">Accesso SAGWEB old</div></div>
                    </div>
                </div>

            </div>

        </div>
        <div style="position:absolute; top: 820px; width: 100%; height: 80px; background-color: #003C5D; color: #FFFFFF; text-align: right; font-size: small;">
            <div style="padding-top: 20px; padding-right: 20px;">Privacy Statement | Terms of Use | P. IVA 10780150016 | © workline All Rights Reserved</div>
        </div>
    </form>
</body>
</html>
