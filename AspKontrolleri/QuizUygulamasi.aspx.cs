using System;
using System.Collections.Generic;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using AspKontrolleri.Models;

namespace AspKontrolleri
{
    public partial class QuizUygulamasi : Page
    {
        /// <summary>Şu anki soru indeksi; ViewState'te tutulur.</summary>
        private int AktifSoru
        {
            get { return ViewState["AktifSoru"] == null ? 0 : (int)ViewState["AktifSoru"]; }
            set { ViewState["AktifSoru"] = value; }
        }

        /// <summary>Kullanıcının verdiği cevapların indeksleri.</summary>
        private List<int> Cevaplar
        {
            get
            {
                var liste = ViewState["Cevaplar"] as List<int>;
                if (liste == null)
                {
                    liste = new List<int>();
                    ViewState["Cevaplar"] = liste;
                }
                return liste;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblSoruSayisi.Text = Soru.Tumu.Count.ToString();
            }
        }

        protected void btnBasla_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            AktifSoru = 0;
            Cevaplar.Clear();
            SoruyuGoster();
            mvQuiz.SetActiveView(vSoru);
        }

        protected void btnSonraki_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            Cevaplar.Add(int.Parse(rblSecenekler.SelectedValue));
            AktifSoru++;

            if (AktifSoru < Soru.Tumu.Count)
            {
                SoruyuGoster();
            }
            else
            {
                SonucuGoster();
                mvQuiz.SetActiveView(vSonuc);
            }
        }

        protected void btnTekrar_Click(object sender, EventArgs e)
        {
            AktifSoru = 0;
            Cevaplar.Clear();
            SoruyuGoster();
            mvQuiz.SetActiveView(vSoru);
        }

        private void SoruyuGoster()
        {
            Soru soru = Soru.Tumu[AktifSoru];
            int toplam = Soru.Tumu.Count;

            lblSoruNo.Text = string.Format("Soru {0} / {1}", AktifSoru + 1, toplam);
            pnlIlerleme.Style["width"] = (AktifSoru * 100 / toplam) + "%";
            lblSoru.Text = Server.HtmlEncode(soru.Metin);

            rblSecenekler.Items.Clear();
            for (int i = 0; i < soru.Secenekler.Length; i++)
            {
                rblSecenekler.Items.Add(new ListItem(Server.HtmlEncode(soru.Secenekler[i]), i.ToString()));
            }

            btnSonraki.Text = AktifSoru == toplam - 1 ? "Testi Bitir ✔" : "Sonraki Soru →";
        }

        private void SonucuGoster()
        {
            int dogru = 0;
            var sb = new StringBuilder("<table class=\"tablo\"><tr><th>#</th><th>Soru</th><th>Senin Cevabın</th><th>Doğru Cevap</th></tr>");

            for (int i = 0; i < Soru.Tumu.Count; i++)
            {
                Soru soru = Soru.Tumu[i];
                int cevap = Cevaplar[i];
                bool dogruMu = cevap == soru.DogruIndex;
                if (dogruMu)
                {
                    dogru++;
                }

                sb.AppendFormat("<tr><td>{0}</td><td>{1}</td><td class=\"{2}\">{3} {4}</td><td>{5}</td></tr>",
                    i + 1,
                    Server.HtmlEncode(soru.Metin),
                    dogruMu ? "cevap-dogru" : "cevap-yanlis",
                    dogruMu ? "✔" : "✘",
                    Server.HtmlEncode(soru.Secenekler[cevap]),
                    Server.HtmlEncode(soru.Secenekler[soru.DogruIndex]));
            }
            sb.Append("</table>");

            int yuzde = dogru * 100 / Soru.Tumu.Count;
            lblTebrik.Text = "Tebrikler " + Server.HtmlEncode(txtIsim.Text.Trim()) + ", testi tamamladın!";
            lblSkor.Text = string.Format("{0} / {1}  (%{2})", dogru, Soru.Tumu.Count, yuzde);
            lblYorum.Text = yuzde >= 85 ? "Mükemmel! Web Forms konusunda gerçekten iyisin."
                          : yuzde >= 60 ? "Güzel sonuç, biraz tekrarla zirvedesin."
                          : "Konuları tekrar edip yeniden dene, başarabilirsin!";
            litDetay.Text = sb.ToString();
        }
    }
}
