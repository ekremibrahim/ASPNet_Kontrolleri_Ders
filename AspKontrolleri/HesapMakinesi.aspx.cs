using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AspKontrolleri
{
    public partial class HesapMakinesi : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtSayi1.Focus();
            }
        }

        protected void btnHesapla_Click(object sender, EventArgs e)
        {
            double sayi1, sayi2;
            if (!double.TryParse(txtSayi1.Text.Trim(), out sayi1) ||
                !double.TryParse(txtSayi2.Text.Trim(), out sayi2))
            {
                HataGoster("Lütfen iki geçerli sayı girin.");
                return;
            }

            string islem = ddlIslem.SelectedValue;
            if ((islem == "/" || islem == "%") && sayi2 == 0)
            {
                HataGoster("Sıfıra bölme yapılamaz.");
                return;
            }

            double sonuc = Hesapla(sayi1, sayi2, islem);
            string kayit = string.Format("{0} {1} {2} = {3}", sayi1, islem, sayi2, Math.Round(sonuc, 6));

            lblSonuc.Text = kayit;
            lblSonuc.CssClass = "sonuc basarili";

            // ListBox öğeleri ViewState sayesinde postback'ler arasında korunur.
            lstGecmis.Items.Insert(0, new ListItem(DateTime.Now.ToString("HH:mm:ss") + "  →  " + kayit));
            lblIslemSayisi.Text = lstGecmis.Items.Count.ToString();
        }

        protected void btnTemizle_Click(object sender, EventArgs e)
        {
            lstGecmis.Items.Clear();
            lblIslemSayisi.Text = "0";
            lblSonuc.Text = string.Empty;
        }

        private static double Hesapla(double a, double b, string islem)
        {
            switch (islem)
            {
                case "+": return a + b;
                case "-": return a - b;
                case "*": return a * b;
                case "/": return a / b;
                case "%": return a % b;
                case "^": return Math.Pow(a, b);
                default: throw new ArgumentException("Bilinmeyen işlem: " + islem);
            }
        }

        private void HataGoster(string mesaj)
        {
            lblSonuc.Text = mesaj;
            lblSonuc.CssClass = "sonuc hatali";
        }
    }
}
