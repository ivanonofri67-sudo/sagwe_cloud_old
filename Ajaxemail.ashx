<%@ WebHandler Language="C#" Class="Ajaxemail" %>

using System;
using System.Web;
using System.Net.Mail;

public class Ajaxemail : IHttpHandler {

    public void ProcessRequest (HttpContext context) {
        context.Response.ContentType = "text/plain";
        try
        {
            string TXcontanome = context.Request.Form["TXcontanome"];
            string TXcontacognome = context.Request.Form["TXcontacognome"];
            string TXcontaemail = context.Request.Form["TXcontaemail"];
            string TXcontaazienda = context.Request.Form["TXcontaazienda"];
            string TXcontaindirizzo = context.Request.Form["TXcontaindirizzo"];
            string TXcontacitta = context.Request.Form["TXcontacitta"];
            string TXcontaprovincia = context.Request.Form["TXcontaprovincia"];
            string TXcontaCAP = context.Request.Form["TXcontaCAP"];
            string TXcontatelefono = context.Request.Form["TXcontatelefono"];
            string TXcontarichiesta = context.Request.Form["TXcontarichiesta"];

            string strHTML = "";
            strHTML += " Richiesta inviata da : " + TXcontanome + " " + TXcontacognome + "\n";
            strHTML += " email : " + TXcontaemail + "\n";
            strHTML += " Aazienda : " + TXcontaazienda + "\n";
            strHTML += " indirizzo : " + TXcontaindirizzo + "\n";
            strHTML +=  TXcontaCAP + " - " + TXcontacitta + " (" + TXcontaprovincia + ")\n";
            strHTML += " Telefono : " + TXcontatelefono + "\n";
            strHTML += " Richiesta : " + TXcontarichiesta + "\n";

            string IndirizzoIp= HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];
            SmtpClient Smtp_Server = new SmtpClient("smtp.worklinecomputer.it");
            MailMessage e_mail = new MailMessage();

            //Smtp_Server.UseDefaultCredentials = false;
            //Smtp_Server.Host = "smtp.ederagiardini.it";
            //Smtp_Server.Port = 25;
            //Smtp_Server.Credentials = new NetworkCredential("sender@xxxxxxxxx.it", "xxxxxxxxx");
            //e_mail = new MailMessage();
            e_mail.From = new MailAddress(TXcontaemail);
            e_mail.To.Add("info@worklinecomputer.it");
            e_mail.Subject = "Richiesta Informazione";
            // e_mail.IsBodyHtml = false;
            e_mail.Body = strHTML + "\t" + IndirizzoIp;
            //Smtp_Server.Send(e_mail);
            Smtp_Server.DeliveryMethod = SmtpDeliveryMethod.Network;

            Smtp_Server.Send(e_mail);


            //Smtp_Server.Send("info@ederagiardini.it",TXsendemail,"Richiesta Informazione",strHTML + Environment.NewLine + IndirizzoIp);

            //ScriptManager.RegisterStartupScript(null, typeof(Page), "UniqueID", "alert('sdf');", true);

            //context.Response.Write("error");


        }
        catch (Exception ac)
        {

        }
    }

    public bool IsReusable {
        get {
            return false;
        }
    }

}