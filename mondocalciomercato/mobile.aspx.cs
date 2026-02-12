using System;
using System.Net;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Drawing.Printing;
using System.Reflection.Emit;

public partial class mobile : System.Web.UI.Page
{
    public string localdomain;
    public string mobiledomain;
    public string localdomainsito;
    public string localdomainlevel2;
    protected void Page_Load(object sender, EventArgs e)
    {
        localdomain = "default.aspx";
        mobiledomain = "mobile.aspx";
        localdomainsito = "www.sagweb.it/mondocalciomercato/mobile.aspx";
        localdomainlevel2 = "https://www.sagweb.it/mondocalciomercato";
        string lkstr = "https://m.tuttomercatoweb.com";
        string lkstrhtml = "";
        string news = "";
        string grp = "";
        string idnet = "";
        string idtmw = "";
        string idword = "";
        string periodo = "";
        string vvgrp = "";

        if (!IsPostBack)
        {
            news = Request.QueryString["news"];
            grp = Request.QueryString["grp"];
            idnet = Request.QueryString["idnet"];
            idtmw = Request.QueryString["idtmw"];
            if (news + "" == "")
            {
                if (grp + "" != "")
                {
                    if (grp == "/privacy-policy/")
                    {
                        //newslista.Text = "<div class=\"sx\" id=\"tcc-read\">\r\n\t<div class=\"tcc-border upper date\"><h1>Privacy Policy</h1></div>\r\n\t<div class=\"text\">\r\n\t\t<p>Il GDPR (General Data Protection Regulation) è il regolamento europeo 2016/679 relativo alla protezione delle persone fisiche con riguardo al trattamento dei dati personali, nonché alla libera circolazione di tali dati. L'obiettivo primario del GDPR è di rafforzare la sicurezza e la protezione dei dati relativi alle persone fisiche.</p>\r\n\t\t<p>Il titolare del trattamento dei dati personali TC&amp;C srl con sede legale a Piazza Dante 2, 52025 Montevarchi (AR), informa gli utenti del sito www.tuttomercatoweb.com che, in linea col principio di responsabilizzazione introdotto dal GDPR, ha avviato un modello organizzativo di gestione della protezione dei dati personali, individuando ruoli e responsabilità. In questo contesto sono stati rivisti e aggiornati i contenuti della privacy policy e della cookie policy per i siti internet gestiti da TC&amp;C srl.</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">1. MODULI DI CONTATTO</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Sui siti internet gestiti da TC&amp;C srl sono presenti moduli di contatto finalizzati a richieste volontarie di informazioni, i dati personali raccolti non vengono salvati né memorizzati elettronicamente ma inviati direttamente via e-mail al destinatario della richiesta di contatto. Per maggiori informazioni su questo punto si legga l'<a href=\"/privacy-policy-form\" class=\"bold underline\">apposita informativa</a>.</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">2. NEWSLETTER</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Su base mensile TC&amp;C srl invia per posta elettronica agli utenti che si sono iscritti alla mailing list delle newsletter che riguardano i contenuti editoriali trattati quali ad esempio il TMW Magazine e Calcio2000. I dati personali forniti dagli utenti iscritti alla mailing list sono raccolti e trattati con strumenti informatici e utilizzati al solo fine di inviare la newsletter e non saranno comunicati a terzi. Per maggiori informazioni su questo punto si legga l'<a href=\"/privacy-policy-newsletter\" class=\"bold underline\">apposita informativa</a>.</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">3. COOKIE E PUBBLICITÀ</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Sui siti internet gestiti da TC&amp;C srl utilizziamo cookie, anche di terze parti, per migliorare l'esperienza di navigazione e per fornirti pubblicità utile e pertinente, Per maggiori informazioni sulla cookie policy si legga l'<a href=\"/privacy-policy-cookie\" class=\"bold underline\">informativa completa</a> che riguarda l'utilizzo dei cookie e le informazioni relative alla loro de-selezione (opt-out).</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">4. TDU E PRIVACY POLICY APP</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Per quanto riguarda le app da noi sviluppate i termini di utilizzo e la privacy policy possono essere consultati alla pagina con l'<a href=\"/termini-di-utilizzo\" class=\"bold underline\">informativa completa</a>.</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">5. DESIGNAZIONE RESPONSABILE DELLA PROTEZIONE DEI DATI (RPD)</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Ai sensi dell'art. 37 del regolamento UE 2016/679 Il titolare del trattamento dei dati personali TC&amp;C srl ha provveduto a designare un responsabile della protezione dei dati personali (RPD anche conosciuto come DPO). Per qualsiasi problematica inerente la protezione dei dati personali si rilasciano i suoi dati di contatto.</p>\r\n\t\t<p>\r\n\t\t\t\t\tDati di contatto del responsabile della protezione dei dati (RPD)<br>\r\n\t\t\tEmail: dpo@daily.it\t\t\t\t</p>\r\n\t</div>\r\n\t<div class=\"text right\">\r\n\t\t<p class=\"tcc-small\">Versione informativa: 19/12/2022</p>\r\n\t</div>\r\n</div>";
                        //divdoppio = false;
                    }
                    else
                    {
                        lkstrhtml = loadstr(lkstr + grp );
                        Lbcorpo.Text = newsgrp(lkstrhtml);
                    }
                 }
                else
                {
                    lkstrhtml = loadstr(lkstr );
                    Lbcorpo.Text = newsgrp(lkstrhtml);
                }

 
            }
            else 
            { 
                if (idnet + "" != "") { idnet = "&idnet=" + idnet; }
                if (idtmw + "" != "") { idtmw = "&idtmw=" + idtmw; }
                lkstrhtml = loadstr(lkstr + news + idnet + idtmw);
                //extrachiamata = news.Substring(1, news.IndexOf("/", 1, news.Length - 1) - 1);
                //LBmetafb = metafb(lkstrhtml);
                //stylehead(lkstrhtml, extrachiamata);
                
                Lbcorpo.Text = newssele(lkstrhtml);
                //lbdivdx.Text = divdx(lkstrhtml);
            }


                //lkstrhtml = loadstr(lkstr);
            //Lbcorpo.Text = TABcorpo(lkstrhtml);
        }
    }
    private string newsgrp(string myString)
    {
        string htmlcomposto = "";
        string myString2 = "";
        int _find = 0;
        int _findend = 0;
        int _memfind = 0;
        _find = myString.IndexOf("<div id=\"container", 0, myString.Length);
        if (_find != -1)
        {
            _findend = myString.IndexOf("<div id=\"menuPanel", _find, myString.Length - _find);
            if (_findend != -1)
            {
                htmlcomposto = myString.Substring(_find, _findend - _find - 4);
            }
        }
        else
        { _find = 0; }

        _find = htmlcomposto.IndexOf("<div class=\"list", 0, htmlcomposto.Length);
        if (_find != -1)
        {
            _find = htmlcomposto.IndexOf("<style>", _find, htmlcomposto.Length - _find);
            if (_find != -1)
            {
                _findend = htmlcomposto.IndexOf("</script>", _find, htmlcomposto.Length - _find);
                if (_findend != -1)
                {
                    myString2 = htmlcomposto.Substring(0, _find);
                    myString2 = htmlcomposto.Substring(_findend + 9);
                    htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend+9);
                }
            }
        }
        else
        { _find = 0; }

        _find = htmlcomposto.IndexOf("<div class=\"sticky-container adv-margin", 0, htmlcomposto.Length);
        if (_find != -1)
        {
                _findend = htmlcomposto.IndexOf("<div style=\"width:100%; text-align: center", _find, htmlcomposto.Length - _find);
                if (_findend != -1)
                {
                    myString2 = htmlcomposto.Substring(0, _find);
                    myString2 = htmlcomposto.Substring(_findend );
                    htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend );
                }
            
        }
        else
        { _find = 0; }

        _find = htmlcomposto.IndexOf("<div id=\"load10", 0, htmlcomposto.Length);
        if (_find != -1)
        {
            _findend = htmlcomposto.IndexOf("<div class=\"adv-margin", _find, htmlcomposto.Length- _find);
            if (_findend != -1)
            {
                _findend = htmlcomposto.IndexOf("<div style=\"width:100%; text-align: center", _findend, htmlcomposto.Length - _findend);
                if (_findend != -1)
                {
                    myString2 = htmlcomposto.Substring(0, _find);
                    myString2 = htmlcomposto.Substring(_findend);
                    htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend);
                }
            }

        }
        else
        { _find = 0; }
        _find = htmlcomposto.IndexOf("<div id=\"load20", 0, htmlcomposto.Length);
        if (_find != -1)
        {
            _findend = htmlcomposto.IndexOf("<div class=\"sticky-container adv-margin", _find, htmlcomposto.Length - _find);
            if (_findend != -1)
            {
                _findend = htmlcomposto.IndexOf("<div style=\"width:100%; text-align: center", _findend, htmlcomposto.Length - _findend);
                if (_findend != -1)
                {
                    myString2 = htmlcomposto.Substring(0, _find);
                    myString2 = htmlcomposto.Substring(_findend);
                    htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend);
                }
            }

        }
        else
        { _find = 0; }


        //mp_footer
        string addfoot = "<div class=\"footer\">\r\n\r\n<div>© MONDOcalciomercato</div>\r\n<div class=\"small\">Testata giornalistica </div>\t\r\n<div class=\"small\"><a href=\"<% =mobiledomain %>?news=/privacy-policy/\">Privacy Policy</a></div>\r\n\t\t<div class=\"small\"><a id=\"displayConsentUiLink\" href=\"#\">Consenso Cookie</a>\r\n<script>document.getElementById('displayConsentUiLink').addEventListener('click',function(event){event.preventDefault();window.__lxG__consent__.showConsent();},false);</script>\r\n\r\n\t\t</div>\r\n</div>";
        _find = htmlcomposto.IndexOf("<div id=\"mp_footer", 0, htmlcomposto.Length - 0);
        if (_find != -1)
        {
            _findend = htmlcomposto.IndexOf("Consenso Cookie</a>", _find - 50, htmlcomposto.Length - _find + 50);
            if (_find != -1)
            {
                _findend = htmlcomposto.IndexOf("</div>", _findend, htmlcomposto.Length - _findend);
                if (_findend != -1)
                {
                    myString2 = htmlcomposto.Substring(0, _find - 10);
                    myString2 = htmlcomposto.Substring(_findend + 13);
                    htmlcomposto = htmlcomposto.Substring(0, _find - 10) + addfoot + htmlcomposto.Substring(_findend + 13) + "</div>";
                }
            }

        }
        else
        {
            _find = _memfind;
        }

        _find = htmlcomposto.IndexOf("<div class=\"paging", 0, htmlcomposto.Length - 0);
        if (_find != -1)
        {

            _findend = htmlcomposto.IndexOf("</div>", _find, htmlcomposto.Length - _find);
            if (_findend != -1)
            {
                myString2 = htmlcomposto.Substring(_find, _findend+6- _find);
                myString2= myString2.Replace("<a href=\"/", "<a href=\"" + mobiledomain + "?grp=/");
                //myString2 = htmlcomposto.Substring(0, _find);
                //myString2 = htmlcomposto.Substring(_findend + 6);
                htmlcomposto = htmlcomposto.Substring(0, _find)  + myString2 + htmlcomposto.Substring(_findend + 6) ;
            }
            

        }
        else
        {
            _find = _memfind;
        }




        htmlcomposto = htmlcomposto.Replace("<a href=\"/", "<a href=\"" + mobiledomain + "?news=/");
        
        return htmlcomposto;
    }


    private string newssele(string myString)
    {
        string htmlcomposto = "";
        string myString2 = "";
        int _find = 0;
        int _findend = 0;
        int _memfind = 0;

        _find = myString.IndexOf("<div id=\"container", 0, myString.Length);
        if (_find != -1)
        {
            _findend = myString.IndexOf("<div id=\"menuPanel", _find, myString.Length - _find);
            if (_findend != -1)
            {
                htmlcomposto = myString.Substring(_find, _findend - _find - 4);
            }
        }
        else
        { _find = 0; }  
        _find = htmlcomposto.IndexOf("<div class=\"articolo", 0, htmlcomposto.Length);
        if (_find != -1)
        { 
            _find = htmlcomposto.IndexOf("<style>", _find, htmlcomposto.Length- _find);
            if (_find != -1)
            {
                _findend = htmlcomposto.IndexOf("<div class=\"articolo", _find, htmlcomposto.Length - _find);
                if (_findend != -1)
                {
                    htmlcomposto = htmlcomposto.Substring(0, _find)+ htmlcomposto.Substring(_findend);
                }
            }       
        }
        else
        { _find = 0; }
        _memfind = _find;
        _find = htmlcomposto.IndexOf("<div class=\"adv-margin adv-width center clear", _find, htmlcomposto.Length - _find);
        if (_find != -1) 
        {
            _findend = htmlcomposto.IndexOf("<div class=\"list", _find, htmlcomposto.Length - _find);
            if (_findend != -1)
            {

                htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend);
            }
        } 
        else
        {
            _find = _memfind;
        }
        //_memfind = _find;
        _find = _memfind;
        _find = htmlcomposto.IndexOf("<div class=\"adv-margin adv-width-box", _find, htmlcomposto.Length - _find);
        if (_find != -1)
        {
            _findend = htmlcomposto.IndexOf("<script async=\"async", _find, htmlcomposto.Length - _find);
            if (_findend != -1)
            {
                _findend = htmlcomposto.IndexOf("</div>", _findend, htmlcomposto.Length - _findend);
                if (_findend != -1)
                {
                    htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend+12);
                }
            }
        }
        else
        {
            _find = _memfind;
        }
        _memfind = _find;
        _find = htmlcomposto.IndexOf("<div class=\"adv-margin", _find, htmlcomposto.Length - _find);
        if (_find != -1)
        {
            _findend = htmlcomposto.IndexOf("<div style=\"width:100%; text-align:cente", _find, htmlcomposto.Length - _find);
            if (_findend != -1)
            {

                htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend);
            }
        }
        else
        {
            _find = _memfind;
        }
        _memfind = _find;
        //social
        _find = htmlcomposto.IndexOf("<a href=\"https://www.facebook.com/dialog", 0, htmlcomposto.Length - 0);
        if (_find != -1)
        {
            _find = htmlcomposto.IndexOf("<div class=\"icons read", _find-50, htmlcomposto.Length - _find+50);
            if (_find != -1)
            { 
                _findend = htmlcomposto.IndexOf("</script>", _find, htmlcomposto.Length - _find);
                if (_findend != -1)
                {
                    myString2 = htmlcomposto.Substring(0, _find);
                    myString2 = htmlcomposto.Substring(_findend + 9);
                    htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend+9);
                }
            }
            
        }
        else
        {
            _find = _memfind;
        }
        //mp_footer
        string addfoot = "<div class=\"footer\">\r\n\r\n<div>© MONDOcalciomercato</div>\r\n<div class=\"small\">Testata giornalistica </div>\t\r\n<div class=\"small\"><a href=\"<% =mobiledomain %>?news=/privacy-policy/\">Privacy Policy</a></div>\r\n\t\t<div class=\"small\"><a id=\"displayConsentUiLink\" href=\"#\">Consenso Cookie</a>\r\n<script>document.getElementById('displayConsentUiLink').addEventListener('click',function(event){event.preventDefault();window.__lxG__consent__.showConsent();},false);</script>\r\n\r\n\t\t</div>\r\n</div>";
        _find = htmlcomposto.IndexOf("<div id=\"mp_footer", 0, htmlcomposto.Length - 0);
        if (_find != -1)
        {
            _findend = htmlcomposto.IndexOf("Consenso Cookie</a>", _find - 50, htmlcomposto.Length - _find + 50);
            if (_find != -1)
            {
                _findend = htmlcomposto.IndexOf("</div>", _findend, htmlcomposto.Length - _findend);
                if (_findend != -1)
                {
                    myString2 = htmlcomposto.Substring(0, _find-10);
                    myString2 = htmlcomposto.Substring(_findend + 13);
                    htmlcomposto = htmlcomposto.Substring(0, _find-10) + addfoot + htmlcomposto.Substring(_findend + 13) + "</div>";
                }
            }

        }
        else
        {
            _find = _memfind;
        }

       
        htmlcomposto = htmlcomposto.Replace("<a href=\"/", "<a href=\"" + mobiledomain + "?news=/");

        return htmlcomposto;
    }
    private string TABcorpo(string myString)
    {
        string htmlcomposto = "";
        string myString2 = "";

        int _find = 0;
        int _findend = -1;

        //caricameto corpo
        _find = myString.IndexOf("<div id=\"container", 0, myString.Length);
        if (_find != -1)
        {
            _findend = myString.IndexOf("var domain = '';", _find, myString.Length - _find);
            if (_findend != -1)
            {
                myString2 = myString.Substring(0, _find);
                myString2 = myString.Substring(_findend);
                htmlcomposto = myString.Substring(_find, _findend-_find-9) ;
            }
        }








        return htmlcomposto;
    }
    private string loadstr(string lkstr)
    {
        WebRequest myRequest;
        WebResponse myResponse;
        System.IO.Stream myStream;
        System.IO.StreamReader myStreamReader;
        String myString;

        myRequest = WebRequest.Create(lkstr);
        myResponse = myRequest.GetResponse();
        myStream = myResponse.GetResponseStream();
        myStreamReader = new System.IO.StreamReader(myStream);
        myString = myStreamReader.ReadToEnd();
        myResponse.Close();
        return myString;
    }
}