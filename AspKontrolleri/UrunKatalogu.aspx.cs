using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AspKontrolleri.Models;

namespace AspKontrolleri
{
    public partial class UrunKatalogu : Page
    {
        private const string SessionAnahtari = "Sepet";

        private List<SepetSatiri> Sepet
        {
            get
            {
                var sepet = Session[SessionAnahtari] as List<SepetSatiri>;
                if (sepet == null)
                {
                    sepet = new List<SepetSatiri>();
                    Session[SessionAnahtari] = sepet;
                }
                return sepet;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlKategori.Items.Add(new ListItem("Tüm Kategoriler", ""));
                foreach (string kategori in Urun.Tumu.Select(u => u.Kategori).Distinct().OrderBy(k => k))
                {
                    ddlKategori.Items.Add(new ListItem(kategori));
                }

                UrunleriBagla();
                SepetiBagla();
            }
        }

        protected void Filtrele(object sender, EventArgs e)
        {
            UrunleriBagla();
        }

        protected void rptUrunler_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "Ekle")
            {
                return;
            }

            int urunId = Convert.ToInt32(e.CommandArgument);
            Urun urun = Urun.Tumu.FirstOrDefault(u => u.Id == urunId);
            if (urun == null)
            {
                return;
            }

            SepetSatiri satir = Sepet.FirstOrDefault(s => s.UrunId == urunId);
            if (satir == null)
            {
                Sepet.Add(new SepetSatiri { UrunId = urun.Id, Ad = urun.Ad, BirimFiyat = urun.Fiyat, Adet = 1 });
            }
            else
            {
                satir.Adet++;
            }

            lblMesaj.Text = string.Empty;
            SepetiBagla();
        }

        protected void rptSepet_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int urunId = Convert.ToInt32(e.CommandArgument);
            SepetSatiri satir = Sepet.FirstOrDefault(s => s.UrunId == urunId);
            if (satir == null)
            {
                return;
            }

            if (e.CommandName == "Arttir")
            {
                satir.Adet++;
            }
            else if (e.CommandName == "Azalt")
            {
                satir.Adet--;
                if (satir.Adet <= 0)
                {
                    Sepet.Remove(satir);
                }
            }

            SepetiBagla();
        }

        protected void btnSepetiBosalt_Click(object sender, EventArgs e)
        {
            Sepet.Clear();
            lblMesaj.Text = string.Empty;
            SepetiBagla();
        }

        protected void btnSiparis_Click(object sender, EventArgs e)
        {
            if (Sepet.Count == 0)
            {
                lblMesaj.CssClass = "hata";
                lblMesaj.Text = "Sepetiniz boş.";
                return;
            }

            lblMesaj.CssClass = "bilgi";
            lblMesaj.Text = string.Format("Siparişiniz alındı! {0} ürün, toplam {1:C}.",
                Sepet.Sum(s => s.Adet), Sepet.Sum(s => s.Tutar));
            Sepet.Clear();
            SepetiBagla();
        }

        private void UrunleriBagla()
        {
            IEnumerable<Urun> urunler = Urun.Tumu;

            if (!string.IsNullOrEmpty(ddlKategori.SelectedValue))
            {
                urunler = urunler.Where(u => u.Kategori == ddlKategori.SelectedValue);
            }

            string aranan = txtAra.Text.Trim();
            if (aranan.Length > 0)
            {
                urunler = urunler.Where(u => u.Ad.IndexOf(aranan, StringComparison.CurrentCultureIgnoreCase) >= 0);
            }

            List<Urun> sonuc = urunler.ToList();
            rptUrunler.DataSource = sonuc;
            rptUrunler.DataBind();

            lblSonucSayisi.Text = sonuc.Count + " ürün listeleniyor";
            lblBulunamadi.Visible = sonuc.Count == 0;
        }

        private void SepetiBagla()
        {
            rptSepet.DataSource = Sepet;
            rptSepet.DataBind();

            bool bos = Sepet.Count == 0;
            lblSepetBos.Visible = bos;
            btnSepetiBosalt.Visible = !bos;
            lblToplam.Text = Sepet.Sum(s => s.Tutar).ToString("C");
        }
    }
}
