using System.Collections.Generic;

namespace AspKontrolleri.Models
{
    public class Soru
    {
        public string Metin { get; set; }
        public string[] Secenekler { get; set; }
        public int DogruIndex { get; set; }

        public static readonly IList<Soru> Tumu = new List<Soru>
        {
            new Soru
            {
                Metin = "Sayfa ilk kez yüklendiğinde mi yoksa postback ile mi çağrıldığını hangi özellik söyler?",
                Secenekler = new[] { "Page.IsValid", "Page.IsPostBack", "Page.IsCallback", "Page.IsLoaded" },
                DogruIndex = 1
            },
            new Soru
            {
                Metin = "Kontrollerin değerlerini postback'ler arasında sayfa üzerinde gizli alanda saklayan mekanizma hangisidir?",
                Secenekler = new[] { "Session", "Cookie", "ViewState", "Application" },
                DogruIndex = 2
            },
            new Soru
            {
                Metin = "İki TextBox değerinin eşit olup olmadığını kontrol etmek için hangi doğrulayıcı kullanılır?",
                Secenekler = new[] { "RangeValidator", "CompareValidator", "RequiredFieldValidator", "RegularExpressionValidator" },
                DogruIndex = 1
            },
            new Soru
            {
                Metin = "DropDownList seçimi değiştiğinde sayfanın otomatik olarak sunucuya gönderilmesi için hangi özellik true yapılır?",
                Secenekler = new[] { "EnableViewState", "CausesValidation", "AutoPostBack", "AutoEventWireup" },
                DogruIndex = 2
            },
            new Soru
            {
                Metin = "Aşağıdakilerden hangisi kendi HTML şablonunu tamamen geliştiriciye bırakan veri kontrolüdür?",
                Secenekler = new[] { "GridView", "DetailsView", "Repeater", "Calendar" },
                DogruIndex = 2
            },
            new Soru
            {
                Metin = "Sayfa yaşam döngüsünde aşağıdaki olaylardan hangisi en önce gerçekleşir?",
                Secenekler = new[] { "Page_Load", "Page_PreRender", "Page_Init", "Button_Click" },
                DogruIndex = 2
            },
            new Soru
            {
                Metin = "Tüm sayfalarda ortak üst menü ve alt bilgi kullanmak için hangi yapı tercih edilir?",
                Secenekler = new[] { "Master Page", "User Control", "Web.config", "Global.asax" },
                DogruIndex = 0
            },
            new Soru
            {
                Metin = "Kullanıcıya ait veriyi (ör. alışveriş sepeti) sunucuda, sayfalar arasında saklamak için hangisi kullanılır?",
                Secenekler = new[] { "ViewState", "Session", "HiddenField", "QueryString" },
                DogruIndex = 1
            }
        };
    }
}
