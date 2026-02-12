using System;
using System.Activities.Expressions;
using System.Net;



public partial class _Default : System.Web.UI.Page
{
    public string localdomain;
    public string localdomainsito;
    public string mobiledomain;
    public string localdomainlevel2;
    public string LBmetafb;
    protected void Page_Load(object sender, EventArgs e)
    {
        localdomain = "default.aspx";
        localdomainsito = "www.sagweb.it/mondocalciomercato/default.aspx";
        localdomainlevel2 = "https://www.sagweb.it/mondocalciomercato";
        mobiledomain = "mobile.aspx";
        string lkstr = "https://www.tuttomercatoweb.com";
        string lkstrhtml = "";
        string news = "";
        string grp = "";
        string idnet = "";
        string idtmw = "";
        string idword = "";
        string periodo = "";
        string vvgrp = "";
        bool divdxbl = true;
        bool divdoppio = true;

        if (!IsPostBack) {
            news = Request.QueryString["news"];
            grp = Request.QueryString["grp"];
            idnet = Request.QueryString["idnet"];
            idtmw = Request.QueryString["idtmw"];
            idword = Request.QueryString["idword"];
            
            string extrachiamata = "";
            Ctcclogo.Text = "<img src=\"img/head-logo.png\" alt=\"MONDOcalciomercato: notizie di calcio e calciomercato\"/>";
            if (news+"" == "") {
                if (grp + "" != "")
                {
                    if (grp  == "/privacy-policy/")
                    {
                        newslista.Text = "<div class=\"sx\" id=\"tcc-read\">\r\n\t<div class=\"tcc-border upper date\"><h1>Privacy Policy</h1></div>\r\n\t<div class=\"text\">\r\n\t\t<p>Il GDPR (General Data Protection Regulation) è il regolamento europeo 2016/679 relativo alla protezione delle persone fisiche con riguardo al trattamento dei dati personali, nonché alla libera circolazione di tali dati. L'obiettivo primario del GDPR è di rafforzare la sicurezza e la protezione dei dati relativi alle persone fisiche.</p>\r\n\t\t<p>Il titolare del trattamento dei dati personali TC&amp;C srl con sede legale a Piazza Dante 2, 52025 Montevarchi (AR), informa gli utenti del sito www.tuttomercatoweb.com che, in linea col principio di responsabilizzazione introdotto dal GDPR, ha avviato un modello organizzativo di gestione della protezione dei dati personali, individuando ruoli e responsabilità. In questo contesto sono stati rivisti e aggiornati i contenuti della privacy policy e della cookie policy per i siti internet gestiti da TC&amp;C srl.</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">1. MODULI DI CONTATTO</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Sui siti internet gestiti da TC&amp;C srl sono presenti moduli di contatto finalizzati a richieste volontarie di informazioni, i dati personali raccolti non vengono salvati né memorizzati elettronicamente ma inviati direttamente via e-mail al destinatario della richiesta di contatto. Per maggiori informazioni su questo punto si legga l'<a href=\"/privacy-policy-form\" class=\"bold underline\">apposita informativa</a>.</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">2. NEWSLETTER</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Su base mensile TC&amp;C srl invia per posta elettronica agli utenti che si sono iscritti alla mailing list delle newsletter che riguardano i contenuti editoriali trattati quali ad esempio il TMW Magazine e Calcio2000. I dati personali forniti dagli utenti iscritti alla mailing list sono raccolti e trattati con strumenti informatici e utilizzati al solo fine di inviare la newsletter e non saranno comunicati a terzi. Per maggiori informazioni su questo punto si legga l'<a href=\"/privacy-policy-newsletter\" class=\"bold underline\">apposita informativa</a>.</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">3. COOKIE E PUBBLICITÀ</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Sui siti internet gestiti da TC&amp;C srl utilizziamo cookie, anche di terze parti, per migliorare l'esperienza di navigazione e per fornirti pubblicità utile e pertinente, Per maggiori informazioni sulla cookie policy si legga l'<a href=\"/privacy-policy-cookie\" class=\"bold underline\">informativa completa</a> che riguarda l'utilizzo dei cookie e le informazioni relative alla loro de-selezione (opt-out).</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">4. TDU E PRIVACY POLICY APP</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Per quanto riguarda le app da noi sviluppate i termini di utilizzo e la privacy policy possono essere consultati alla pagina con l'<a href=\"/termini-di-utilizzo\" class=\"bold underline\">informativa completa</a>.</p>\r\n\t</div>\r\n\t<div class=\"tcc-border upper date\">5. DESIGNAZIONE RESPONSABILE DELLA PROTEZIONE DEI DATI (RPD)</div>\r\n\t<div class=\"text\">\r\n\t\t<p>Ai sensi dell'art. 37 del regolamento UE 2016/679 Il titolare del trattamento dei dati personali TC&amp;C srl ha provveduto a designare un responsabile della protezione dei dati personali (RPD anche conosciuto come DPO). Per qualsiasi problematica inerente la protezione dei dati personali si rilasciano i suoi dati di contatto.</p>\r\n\t\t<p>\r\n\t\t\t\t\tDati di contatto del responsabile della protezione dei dati (RPD)<br>\r\n\t\t\tEmail: dpo@daily.it\t\t\t\t</p>\r\n\t</div>\r\n\t<div class=\"text right\">\r\n\t\t<p class=\"tcc-small\">Versione informativa: 19/12/2022</p>\r\n\t</div>\r\n</div>";
                        divdoppio = false;
                    }
                    else
                    {

                        vvgrp = grp + "               ";
                        switch (vvgrp.Substring(0, 15))
                        {
                            case "/calciomercato/":
                                if (grp.Length != 15)
                                {
                                    periodo = Request.QueryString["periodo"];
                                    lkstr = lkstr + "periodo=" + periodo;
                                }
                                lkstrhtml = loadstr(lkstr + grp);
                                Lbtccpage.Text = TABcalciomercato(lkstrhtml);
                                divdoppio = false;
                                break;
                            case "/calendario_cla":

                                lkstrhtml = loadstr(lkstr + grp);
                                Lbtccpage.Text = TABcalendario(lkstrhtml);
                                divdoppio = false;
                                break;
                            default:
                                lkstr = lkstr + grp;
                                extrachiamata = grp.Substring(1, grp.IndexOf("/", 1, grp.Length - 1) - 1);
                                break;
                        }

                    }
                }
                if (divdoppio)
                {

                
                if ((idtmw + "" != "") || (idnet + "" != ""))
                {
                    if (idnet + "" != "") { idnet = "&idnet=" + idnet; }
                    if (idtmw + "" != "") { idtmw = "&idtmw=" + idtmw; }
                    
                    lkstrhtml = loadstr(lkstr + idtmw+ idnet);
                        LBmetafb = metafb(lkstrhtml);
                        stylehead(lkstrhtml, extrachiamata);
                    newslista.Text = newssele(lkstrhtml);

                } 
                else
                {
                    
                    lkstrhtml = loadstr(lkstr);
                    stylehead(lkstrhtml, extrachiamata);
                    newslista.Text = newshome(lkstrhtml);
                    

                }

                }
                    if (divdxbl)
                    {
                        lbdivdx.Text = divdx(lkstrhtml);
                    }

            } else {
                if (news== "searchform")
                {
                    if (idword != "")
                    {
                        lkstrhtml = loadstr(lkstr + "?action=searchform&word=" + idword + "&send=Cerca");
                        newslista.Text = newshome(lkstrhtml);
                    }
                }
                else
                {
                    if (idnet+"" != "") { idnet = "&idnet=" + idnet; }
                    if (idtmw + "" != "") { idtmw = "&idtmw=" + idtmw; }
                    lkstrhtml =loadstr(lkstr + news + idnet + idtmw);
                    extrachiamata = news.Substring(1, news.IndexOf("/", 1, news.Length-1)-1);
                    LBmetafb = metafb(lkstrhtml);
                    stylehead(lkstrhtml, extrachiamata);
                    newslista.Text = newssele(lkstrhtml);
                    lbdivdx.Text = divdx(lkstrhtml);
                }



                
            }

        }
        

    }
    private string loadstr (string lkstr) 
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
    private string divdx(string myString)
    {
        string htmlcomposto = "";
        string myString2 ="";

        int _find = 0;
        int _findend = -1;
        int _find2 = -1;

        // caricamento divdx
        _find = myString.IndexOf("<div class=\"dx", 0, myString.Length);
        if (_find != -1)
        {
            // _findend = myString.IndexOf("<div class=\"tcc-banner\" style=\"height: auto; min-height: 90px; margin-top:1em;\" id=\"div-masthead-bottom_a_lazy", _find, myString.Length- _find);
            _findend = myString.IndexOf("<div class=\"tcc-banner\" style=\"height: auto; min-height: 90px; margin-top:1em;\" id=\"div-masthead-bottom_", _find, myString.Length- _find);
            if (_findend != -1 )
            {
                myString2 = myString.Substring(_find + 16, _findend - _find - 30);
                _findend = myString2.IndexOf("<div id=\"img_a_lazy", 0, myString2.Length);
                if (_findend != -1)
                {
                    myString2 = myString2.Substring(0, _findend - 14);
                }
            }
            else
            {
                _findend = myString.IndexOf("<div id=\"tcc-foot", _find, myString.Length - _find);
                if (_findend != -1)
                {
                    myString2 = myString.Substring(_find + 16, _findend - _find - 18);
                }
            }
        }
        // div tcc-banner
        bool xxpas = true;
        while (xxpas)
        {
            _find = myString2.IndexOf("<div class=\"tcc-banner\" style=\"height: auto; min-height: 250px;", 0, myString2.Length);
            if (_find != -1)
            {
                _findend = myString2.IndexOf("</script>", _find, myString2.Length- _find);
                if (_findend != -1)
                {
                    _find2 = myString2.IndexOf("<div", _findend, myString2.Length - _findend);
                    if (_find2 != -1) { _findend = _find2; }
                    myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend-1);
                }
            } 
            else
            {
                xxpas = false;
            }
        }
        //adv_margin center clear
        _find = myString2.IndexOf("<div class=\"adv_margin center clear", 0, myString2.Length);
        if (_find != -1)
        {
            _findend = myString2.IndexOf("</script>", _find, myString2.Length- _find);

            if (_findend != -1)
            {

                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 9);
            }
        }
        //app tcc-border-radius center
        _find = myString2.IndexOf("<div class=\"app tcc-border-radius center", 0, myString2.Length);
        if (_find != -1)
        {
            _findend = myString2.IndexOf("</div>", _find, myString2.Length - _find);

            if (_findend != -1)
            {
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 6);
            }
        }
        //mtop mbottom tcc-screen"
        _find = myString2.IndexOf("<div class=\"mtop mbottom tcc-screen", 0, myString2.Length);
        if (_find != -1)
        {
            _findend = myString2.IndexOf("</div>", _find, myString2.Length - _find);

            if (_findend != -1)
            {
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 6);
            }
        }
        //end_read tmwradio
        _find = myString2.IndexOf("<div class=\"end_read tmwradio", 0, myString2.Length);
        if (_find != -1)
        {
            _findend = myString2.IndexOf("tcc-clear", _find, myString2.Length - _find);
            if (_findend != -1)
            {
                _findend = myString2.IndexOf("</div>", _findend+15, myString2.Length - _findend-15);
                if (_findend != -1)
                {
                    myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 6);
                }
            }
        }
        //box big dxb74
        _find = myString2.IndexOf("<div class=\"box big dxb74", 0, myString2.Length);
        if (_find != -1)
        {
            _findend = myString2.IndexOf("</div>", _find, myString2.Length - _find);

            if (_findend != -1)
            {
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 6);
            }
        }
        //sticky-item
        _find = myString2.IndexOf("<div class=\"sticky-item", 0, myString2.Length);
        if (_find != -1)
        {
            _findend = myString2.IndexOf("</div>", _find, myString2.Length - _find);

            if (_findend != -1)
            {
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 6);
            }
        }
        //class="mbottom mtop
        _find = myString2.IndexOf("<div class=\"mbottom mtop", 0, myString2.Length);
        if (_find != -1)
        {
            _findend = myString2.IndexOf("</div>", _find, myString2.Length - _find);

            if (_findend != -1)
            {
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 6);
            }
        }
        // sticky-container ultima fino alla fine
        _find = myString2.IndexOf("<div class=\"sticky-container\" style=\"height: 1200px", 0, myString2.Length);
        if (_find != -1)
        {

            myString2 = myString2.Substring(0, _find);
           
        }
        //href=www.tmwradio.com/
        _find = myString2.IndexOf("<a href=\"https://www.tmwradio.com/\"", 0, myString2.Length);
        if (_find != -1)
        {
            _find = _find - 58;
            _findend = myString2.IndexOf("</iframe>", _find, myString2.Length- _find);
            if (_findend != -1)
            {
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 12);

            }

        }
        //app center mtop
        _find = myString2.IndexOf("<div class=\"app center mtop", 0, myString2.Length);
        if (_find != -1)
        {
            _findend = myString2.IndexOf("</div>", _find, myString2.Length - _find);

            if (_findend != -1)
            {
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 6);
            }
        }



        htmlcomposto = myString2;
        htmlcomposto = htmlcomposto.Replace("TMW ", "CMC ");
        htmlcomposto = htmlcomposto.Replace("<a href=\"/", "<a href=\"" + localdomain + "?news=/");
        htmlcomposto = htmlcomposto.Replace("<a href=\"https://www.tuttomercatoweb.com/", "<a href=\"" + localdomain + "?news=/");

        return htmlcomposto;

    }
    private string TABcalendario(string myString)
    {
        string htmlcomposto = "";

        //casricamento div sx
        int _find = myString.IndexOf("<div id=\"tcc-calendario-classifica", 0, myString.Length);
        int _findend = myString.IndexOf("div id=\"tcc-foot", _find, myString.Length - _find);
        if (_findend > -1)
        {
            htmlcomposto = myString.Substring(_find, _findend - _find - 11);
        }
        htmlcomposto = htmlcomposto.Replace("href=\"//www.tuttomercatoweb.com/", "href=\"" + localdomain + "?grp=/");
        return htmlcomposto;
    }
    private string TABcalciomercato(string myString)
    {
        string htmlcomposto = "";
        //casricamento div sx
        int _find = myString.IndexOf("<div id=\"tcc-page", 0, myString.Length);
        int _findend = myString.IndexOf("div id=\"tcc-foot", _find, myString.Length- _find);
        if (_findend > -1)
        {
            htmlcomposto = myString.Substring(_find , _findend - _find-6);
        }

        htmlcomposto = htmlcomposto + "<script>alert()</script>";

        htmlcomposto = htmlcomposto.Replace("href=\"//www.tuttomercatoweb.com/", "href=\"" + localdomain + "?grp=/");
        htmlcomposto = htmlcomposto.Replace("<a href=\"/", "<a href=\"" + localdomain + "?grp=/");
        return htmlcomposto;

    }

    private string newssele(string myString)
    {
        string htmlcomposto = "";
        string myString2;
        string myString3;

        int _find2 = 0;
        //int _iniconut = 0;
        
        //casricamento div sx
        int _find = myString.IndexOf("class=\"sx\"", 0, myString.Length);
        int _findend = myString.IndexOf("class=\"dx\"", 0, myString.Length);
        myString2 = myString.Substring(_find + 11, _findend - _find -23);

        // skyContentPlayer
        _find = myString2.IndexOf("<script>var skyContentPlayer = false;", 0, myString2.Length);
        if (_find > 1)
        {
            _findend = myString2.IndexOf("</script>", _find, myString2.Length - _find);
            myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 9);
            
        }
        // script async
        _find = myString2.IndexOf("<script async", 0, myString2.Length);
        if (_find > 1)
        {
            _findend = myString2.IndexOf("</script>", _find, myString2.Length - _find);
           myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 9);
        }
        //social link
        _find = myString2.IndexOf("<div class=\"author right tcc-screen\">", 0, myString2.Length);
        if (_find > 1)
        {
            _find = myString2.IndexOf("<span id=\"button-read", _find, myString2.Length - _find);
            if (_find > 1)
            {
                _findend = myString2.IndexOf("</script>", _find, myString2.Length - _find);
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 9);
            }
            else
            { _find = 0; }

            _find = myString2.IndexOf("<span class=\"share tcc-border-radius facebook center", _find, myString2.Length - _find);
            if (_find > 1)
            {
                _find = myString2.IndexOf("<a href", _find, myString2.Length - _find);
                if (_find > 1)
                {
                    _findend = myString2.IndexOf("</a>", _find, myString2.Length - _find);
                    myString3 = myString2.Substring(_find, _findend - _find);
                    //myString3=myString3.Replace("https%3A%2F%2Fwww.tuttomercatoweb.com", localdomain);
                    myString3 = myString3.Replace("www.tuttomercatoweb.com", "www.sagweb.it%2Fmondocalciomercato%2Fdefault.aspx%3Fnews%3D");
                   
                   
                    myString2 = myString2.Substring(0, _find) + myString3 + myString2.Substring(_findend);
                }
                else
                { _find = 0; }

            }
            else
            { _find = 0; }
            _find = myString2.IndexOf("<span class=\"tmw-font-icon facebook tcc-small", _find, myString2.Length - _find);
            if (_find > 1)
            {
                myString2 = myString2.Substring(0, _find+28) + "tcc-small\"><img src=\"img/btn-facebook-cond.png\" />" + myString2.Substring(_find + 47);
            }
            else
            { _find = 0; }
            _find = myString2.IndexOf("<span class=\"share tcc-border-radius twitter center", _find, myString2.Length - _find);
            if (_find > 1)
            {
                _find = myString2.IndexOf("<a href", _find, myString2.Length - _find);
                if (_find > 1)
                {
                    _findend = myString2.IndexOf("</a>", _find, myString2.Length - _find);
                    myString3 = myString2.Substring(_find, _findend - _find);
                    //myString3 = myString3.Replace("https%3A%2F%2Fwww.tuttomercatoweb.com", localdomain);
                    myString3 = myString3.Replace("www.tuttomercatoweb.com", "www.sagweb.it%2Fmondocalciomercato%2Fdefault.aspx%3Fnews%3D");

                    myString2 = myString2.Substring(0, _find) + myString3 + myString2.Substring(_findend);
                }
                
            }
            

            //_findend = myString2.IndexOf("</div>", _find, myString2.Length- _find);
            //myString2 = myString2.Substring(0, _find)  + myString2.Substring(_findend + 6);

        }

        //extern div 1
        _find = myString2.IndexOf("<div class=\"adv-margin adv-width-box", 0, myString2.Length- 0);
        if (_find > 1)
        {

            _findend = myString2.IndexOf("<p>", _find, myString2.Length - _find);
            if (_findend > 0)
            {               
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 3);
            }
            else
            {
                _findend = myString2.IndexOf("</script>", _find, myString2.Length - _find);
                _findend = myString2.IndexOf("</div>", _findend, myString2.Length - _findend);
                _findend = myString2.IndexOf("</div>", _findend+2, myString2.Length - _findend-2);
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 6);

            }
            
        }

        //extern div 2
        _find = myString2.IndexOf("<div style=\"width: 100%; max-width: 468px; height:", 0, myString2.Length- 0);
        if (_find >1)
        {
            _findend = myString2.IndexOf("<div class=\"links", _find, myString2.Length - _find);
            if (_findend > 1)
            {
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend);
            }  
        }

        //extern div 3
        _find = myString2.IndexOf("<div class=\"tcc-banner", 0, myString2.Length);
        if (_find > 1)
        {
            _findend = myString2.IndexOf("<div class=\"end_read", _find, myString2.Length - _find);
            myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend);
        }

        //data-fluid-zoneid
        _find = myString2.IndexOf("<div style=\"width: 100%; max-width: 468px; height: 290px; overflow: hidden; margin: 20px auto; text-align: center; display: none;\" id=\"tccAdPlayer", 0, myString2.Length);
        if (_find > 1)
        {
            _findend = myString2.IndexOf("</style>", _find, myString2.Length - _find);
            if (_findend > 1)
            {
                    myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 8);                
            }
        }
        //OUTBRAIN
        _find = myString2.IndexOf("<div class=\"OUTBRAIN", 0, myString2.Length);
        if (_find > 1)
        {
            _findend = myString2.IndexOf("</script>", _find+9, myString2.Length - _find-9);
            if (_findend > 1) { 
                _find2 = myString2.IndexOf("</script>", _findend+2, myString2.Length - _findend-2);
                if (_find2 > 1) { _findend = _find2; }
                myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 9);
            }

            

        }
        //link testo
        _find = myString2.IndexOf("<div class=\"text mbottom", 0, myString2.Length);
        if (_find > 1)
        {
            _findend = myString2.IndexOf("<div class=\"links", _find, myString2.Length - _find );
            if (_findend > 1)
            {
                myString3 = myString2.Substring(_find, _findend-_find);
                myString3 = myString3.Replace("TMW ", "CMC ");
                //myString3 = myString3.Replace("<a href=\"https://www.tuttomercatoweb.com/", "<a href=\"" + localdomain + "?news=/");
                myString2 = myString2.Substring(0, _find) + myString3 + myString2.Substring(_findend-2);
                //myString2 = myString2.Replace("<a href=\"https://www.tuttomercatoweb.com/", "<a href=\"" + localdomain + "?news=/");
            }
        }
        // tmwpodcast tmwradio
        _find = myString2.IndexOf("<div class=\"tmwpodcast tmwradio", 0, myString2.Length);
        if(_find < 0)
        {
            _find = myString2.IndexOf("<div class=\"tmwpodcast", 0, myString2.Length);
        }
        if (_find > 1)
        {
            _findend = myString2.IndexOf("<div class=\"small", _find, myString2.Length- _find);
            if (_findend > 1)
            {
                _findend = myString2.IndexOf("</div>", _findend, myString2.Length - _findend);
                if (_findend > 1)
                {
                    myString2 = myString2.Substring(0, _find) + myString2.Substring(_findend + 20);
                }
                    
            }
        }


        myString2 = myString2.Replace("<a href=\"https://www.tuttomercatoweb.com/", "<a href=\"" + localdomain + "?news=/");
        myString2 = myString2.Replace("<a href=\"https://tuttomercatoweb.com/", "<a href=\"" + localdomain + "?news=/");

        myString2 = myString2.Replace("https://tmw-static.tcccdn.com/template/tuttomercatoweb.com/new/img/thumb2.png", "img/thumb2.png");
        myString2 = myString2.Replace("https://tmw-static.tcccdn.com/template/tuttomercatoweb.com/new/img/thumb3.png", "img/thumb3.png");
        myString2 = myString2.Replace("<span class=\"tcc-label tcc-border-radius sans-serif\">tmw", "<span class=\"tcc-label tcc-border-radius sans-serif\">mcm");
        myString2 = myString2.Replace("<span class=\"copyright absolute\">TUTTOmercatoWEB.com</span>", "");
        htmlcomposto = myString2;
        htmlcomposto = htmlcomposto.Replace("title=\"tmw\">tmw</a>", "title=\"mcm\">mcm</a>");
        htmlcomposto = htmlcomposto.Replace("<a href=\"/\"", "<a href=\"./\"");
        htmlcomposto = htmlcomposto.Replace("<a href=\"/", "<a href=\"" + localdomain + "?news=/");
        htmlcomposto = htmlcomposto.Replace(" TMW", " MCM");

        return htmlcomposto;
    }


    private string metafb(string myString)
    {
        string htmlcomposto = "";
        string myString2 = "";
        int _find = 0;
        int _findend = 0;
        //casricamento meta twitter
        _find = myString.IndexOf("<meta property=\"twitter:title", 0, myString.Length);
        if(_find  > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                myString2 = myString.Substring(_find, _findend - _find + 1);
                htmlcomposto += myString2.Replace("TUTTOmercatoWEB.com", "MONDOcalciomercato");
            }
        }
        
        _find = myString.IndexOf("<meta property=\"twitter:description", 0, myString.Length);
        if (_find > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                htmlcomposto += myString.Substring(_find, _findend - _find + 1);
            }
        }

        _find = myString.IndexOf("<meta property=\"twitter:card", 0, myString.Length);
        if (_find > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                htmlcomposto += myString.Substring(_find, _findend - _find + 1);
            }
        }
        _find = myString.IndexOf("<meta property=\"twitter:image", 0, myString.Length);
        if (_find > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                htmlcomposto += myString.Substring(_find, _findend - _find + 1);
            }
        }

        //casricamento meta fb
        _find = myString.IndexOf("<meta property=\"og:title", 0, myString.Length);
        if (_find > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                myString2 = myString.Substring(_find, _findend - _find + 1);
                htmlcomposto += myString2.Replace("TUTTOmercatoWEB.com", "MONDOcalciomercato");
            }
        }   
        _find = myString.IndexOf("<meta property=\"og:url", 0, myString.Length);
        if (_find > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                myString2 = myString.Substring(_find, _findend - _find + 1);
                htmlcomposto += myString2.Replace("www.tuttomercatoweb.com", localdomainsito + "?news=");
            }
        }
        _find = myString.IndexOf("<meta property=\"og:type", 0, myString.Length);
        if (_find > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                htmlcomposto += myString.Substring(_find, _findend - _find + 1);
            }
        }
        _find = myString.IndexOf("<meta property=\"og:description", 0, myString.Length);
        if (_find > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                htmlcomposto += myString.Substring(_find, _findend - _find + 1);
            }
        }
        _find = myString.IndexOf("<meta property=\"og:image", 0, myString.Length);
        if (_find > -1)
        {
            _findend = myString.IndexOf(">", _find, myString.Length - _find);
            if (_findend > -1)
            {
                htmlcomposto += myString.Substring(_find, _findend - _find + 1);
            }
        }
        return htmlcomposto;
    }
    private void stylehead(string myString, string exchi)
    {
        int _findend = 0;
        _findend = myString.IndexOf("</head>", 0, myString.Length);
        int _find = myString.IndexOf("<style>", 0, _findend);
        if( _find != -1)
        {
            _findend = myString.IndexOf("</style>", 0, myString.Length);
            LBstylehead.Text= myString.Substring(_find , _findend - _find + 8);
            if ((exchi != "serie-a")||(exchi != "calcio-estero"))
            {
                Ctcclogo.Text = exchi;
            }
        }
        Cdataoggi.Text = DateTime.Now.ToString("dddd, dd MMMM yyyy HH:mm");
    }
    private string newshome(string myString)
    {
        string htmlcomposto = "";
        string myString2;
        string yycanale = "";
        int _find = 0;
        int _findend = 0;

        // caricamento tcc-screen
        _find = myString.IndexOf("<div class=\"tcc-screen", 0, myString.Length);
        if (_find != -1)
        {
            _findend = myString.IndexOf("<div id=\"tcc-home", 0, myString.Length);
            if(_findend != -1)
            {
                
                myString2 = myString.Substring(_find + 24, _findend - _find -30);
                myString2 = myString2.Replace("<a href=\"/", "<a href=\"" + localdomain + "?news=/");
                newsbanner.Text = myString2;
            }
            
        }
        



        _find = myString.IndexOf("class=\"sx\"", 0, myString.Length);
        _findend = myString.IndexOf("class=\"dx\"", 0, myString.Length);
        myString2=myString.Substring(_find-1, _findend - _find+10);

        _find = myString2.IndexOf("box pp", 0, myString2.Length);
        if ( _find != -1)
        {
            //home

            htmlcomposto= myString2.Substring(12, _find - 24);
            if (htmlcomposto.IndexOf("canale", 0, htmlcomposto.Length) != -1) {yycanale = "</div>";}
            _find = myString2.IndexOf("a href", _find, myString2.Length - _find);
            _findend = myString2.IndexOf("</div>", _find, myString2.Length- _find-1);
            htmlcomposto += "<div class=\"box pp\">" + myString2.Substring(_find-1 , _findend - _find+1) + "</div>";
            //htmlcomposto += myString2.Substring(_findend+7 , myString2.Length- _findend-27)+ yycanale;
            _find = myString2.IndexOf("container", _findend, myString2.Length - _findend);
            htmlcomposto += myString2.Substring(_find -12, myString2.Length - _find - 8) ;
        }
        else
        {
            //serieA
            htmlcomposto = myString2.Substring(12, myString2.Length - 33);

        }

        _find = htmlcomposto.IndexOf("onclick", 0, htmlcomposto.Length);
        if (_find > 1)
        {
            _findend= htmlcomposto.IndexOf("</div>", _find, htmlcomposto.Length- _find);
            myString2 = htmlcomposto.Substring(0, _find - 5);
            myString2 += htmlcomposto.Substring(_findend+10);


            htmlcomposto= myString2;
        }

        //mtop mbottom
        _find = htmlcomposto.IndexOf("<div class=\"mtop mbottom", 0, htmlcomposto.Length);
        if (_find > 1)
        {
            _findend = htmlcomposto.IndexOf("</div>", _find, htmlcomposto.Length - _find);
            if (_findend > 1)
            {
                htmlcomposto = htmlcomposto.Substring(0, _find) + htmlcomposto.Substring(_findend + 6);
            }
        }





        //bonifica href
        htmlcomposto = htmlcomposto.Replace("a href=\"", "a href=\"" + localdomain + "?news=");
        htmlcomposto = htmlcomposto.Replace("https://www.tuttomercatoweb.com", "");
        //bonifica href twm
        htmlcomposto = htmlcomposto.Replace("<span class=\"tcc-label tcc-border-radius sans-serif\">tmw</span>", "");
        htmlcomposto = htmlcomposto.Replace(" class=\"pre-008000\"", "");
        //bonifica href twmradio
        htmlcomposto = htmlcomposto.Replace("<span><span class=\"tcc-label tcc-border-radius sans-serif\">tmw radio</span></span>", "");
        htmlcomposto = htmlcomposto.Replace(" class=\"pre-FF00FF\"", "");
        htmlcomposto = htmlcomposto.Replace("<span><span class=\"tcc-label tcc-border-radius sans-serif\">tmw news</span></span>", "");
        htmlcomposto = htmlcomposto.Replace(" class=\"pre-0000FF\"", "");
        //bonifica href thumb3
        htmlcomposto = htmlcomposto.Replace("https://tmw-static.tcccdn.com/template/tuttomercatoweb.com/new/img/thumb3.png", "./img/thumb3.png");
        //bonifica href TMC
        htmlcomposto = htmlcomposto.Replace("/\">tmw</a>", "\">mcm</a>");
        

        //htmlcomposto = myString2;
        //htmlcomposto.Replace("", "");

        return htmlcomposto;
    }






       
}