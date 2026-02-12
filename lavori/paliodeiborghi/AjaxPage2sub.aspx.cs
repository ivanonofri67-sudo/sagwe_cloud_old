using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AjaxPage2sub : System.Web.UI.Page
{
    public string borgo;
    protected void Page_Load(object sender, EventArgs e)
    {
        borgo = Request.QueryString["borgo"];
        switch (borgo)
        {
            case "stazione":
                imgborgodescri.ImageUrl = "https://firebasestorage.googleapis.com/v0/b/palioborghiairasca.appspot.com/o/pagine%2Fborgostazione.jpg?alt=media&token=b571c9ef-f660-4d0c-a78b-bf73660a5a61";
                break;
            case "sanrocco":
                imgborgodescri.ImageUrl = "https://firebasestorage.googleapis.com/v0/b/palioborghiairasca.appspot.com/o/pagine%2Fborgosanrocco.jpg?alt=media&token=4df9a1b2-dddf-4bab-bcb3-ac2cf1f4f369";
                break;
            case "daval":
                imgborgodescri.ImageUrl = "https://firebasestorage.googleapis.com/v0/b/palioborghiairasca.appspot.com/o/pagine%2Fborgodaval.jpg?alt=media&token=cff86792-3cb3-42fb-afb6-ff01e1efa768";
                break;
            case "aurora":
                imgborgodescri.ImageUrl = "https://firebasestorage.googleapis.com/v0/b/palioborghiairasca.appspot.com/o/pagine%2Fborgoaurora.jpg?alt=media&token=41214584-3636-4107-a2f2-ce96c4b70c5c";
                break;
            case "castello":
                imgborgodescri.ImageUrl = "https://firebasestorage.googleapis.com/v0/b/palioborghiairasca.appspot.com/o/pagine%2Fborgocastello.jpg?alt=media&token=765cd9ec-26ef-46bd-89c1-de53ebbf5142";
                break;
            case "rosella":
                imgborgodescri.ImageUrl = "https://firebasestorage.googleapis.com/v0/b/palioborghiairasca.appspot.com/o/pagine%2Fborgorosella.jpg?alt=media&token=b6c65ad2-1796-4358-87ab-2c597ccc54ce";
                break;
            case "mappa":
                imgborgodescri.ImageUrl = "https://firebasestorage.googleapis.com/v0/b/palioborghiairasca.appspot.com/o/pagine%2Fcartina.jpg?alt=media&token=87307658-4be3-41e1-929d-ed56331de183";
                break;
            default:
                break;
        }
    }
}