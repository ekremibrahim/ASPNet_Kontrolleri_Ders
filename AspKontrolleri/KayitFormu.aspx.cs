using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AspKontrolleri
{
    public partial class KayitFormu : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Takvimi 25 yıl önceye konumlandır; doğum tarihi seçmek kolaylaşsın.
                calDogum.VisibleDate = DateTime.Today.AddYears(-25);
            }
        }

        protected void calDogum_SelectionChanged(object sender, EventArgs e)
        {
            lblSecilenTarih.Text = "Seçilen tarih: " + calDogum.SelectedDate.ToLongDateString();
        }

        protected void cvIlgi_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = cblIlgi.Items.Cast<ListItem>().Any(i => i.Selected);
        }

        protected void cvSozlesme_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = chkSozlesme.Checked;
        }

        protected void btnKaydet_Click(object sender, EventArgs e)
        {
            // İstemci tarafı doğrulama atlatılabilir; sunucuda mutlaka kontrol et.
            if (!Page.IsValid)
            {
                return;
            }

            List<string> ilgiler = cblIlgi.Items.Cast<ListItem>()
                .Where(i => i.Selected)
                .Select(i => i.Text)
                .ToList();

            string dogumTarihi = calDogum.SelectedDate == DateTime.MinValue
                ? "Belirtilmedi"
                : calDogum.SelectedDate.ToShortDateString();

            var sb = new StringBuilder();
            sb.Append("<table class=\"tablo\">");
            SatirEkle(sb, "Ad Soyad", txtAd.Text.Trim() + " " + txtSoyad.Text.Trim());
            SatirEkle(sb, "E-posta", txtEposta.Text.Trim());
            SatirEkle(sb, "Telefon", string.IsNullOrWhiteSpace(txtTelefon.Text) ? "Belirtilmedi" : txtTelefon.Text.Trim());
            SatirEkle(sb, "Yaş", txtYas.Text.Trim());
            SatirEkle(sb, "Şehir", ddlSehir.SelectedItem.Text);
            SatirEkle(sb, "Cinsiyet", rblCinsiyet.SelectedItem.Text);
            SatirEkle(sb, "İlgi Alanları", string.Join(", ", ilgiler));
            SatirEkle(sb, "Doğum Tarihi", dogumTarihi);
            sb.Append("</table>");

            litOzet.Text = sb.ToString();
            pnlForm.Visible = false;
            pnlSonuc.Visible = true;
        }

        protected void btnYeniKayit_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }

        private void SatirEkle(StringBuilder sb, string baslik, string deger)
        {
            // Kullanıcı girdisini HTML'e yazmadan önce mutlaka encode et (XSS koruması).
            sb.AppendFormat("<tr><th>{0}</th><td>{1}</td></tr>",
                Server.HtmlEncode(baslik), Server.HtmlEncode(deger));
        }
    }
}
