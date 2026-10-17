using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AspKontrolleri.Models;

namespace AspKontrolleri
{
    public partial class YapilacaklarListesi : Page
    {
        private const string SessionAnahtari = "Gorevler";

        /// <summary>Görevler Session'da tutulur; sayfadan çıkıp gelince kaybolmaz.</summary>
        private List<Gorev> Gorevler
        {
            get
            {
                var liste = Session[SessionAnahtari] as List<Gorev>;
                if (liste == null)
                {
                    liste = OrnekGorevler();
                    Session[SessionAnahtari] = liste;
                }
                return liste;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ListeyiBagla();
            }
        }

        protected void btnEkle_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int yeniId = Gorevler.Count == 0 ? 1 : Gorevler.Max(g => g.Id) + 1;
            Gorevler.Add(new Gorev
            {
                Id = yeniId,
                Baslik = txtGorev.Text.Trim(),
                Oncelik = int.Parse(ddlOncelik.SelectedValue),
                EklenmeTarihi = DateTime.Now
            });

            txtGorev.Text = string.Empty;
            txtGorev.Focus();
            ListeyiBagla();
        }

        protected void gvGorevler_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "Degistir" && e.CommandName != "Sil")
            {
                return;
            }

            // ButtonField, CommandArgument olarak satır indeksini gönderir.
            int satir = Convert.ToInt32(e.CommandArgument);
            int id = (int)gvGorevler.DataKeys[satir].Value;
            Gorev gorev = Gorevler.FirstOrDefault(g => g.Id == id);
            if (gorev == null)
            {
                return;
            }

            if (e.CommandName == "Degistir")
            {
                gorev.Tamamlandi = !gorev.Tamamlandi;
            }
            else
            {
                Gorevler.Remove(gorev);
            }

            ListeyiBagla();
        }

        protected void gvGorevler_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                var gorev = (Gorev)e.Row.DataItem;
                if (gorev.Tamamlandi)
                {
                    e.Row.CssClass = "tamamlandi";
                }
            }
        }

        protected void ddlFiltre_SelectedIndexChanged(object sender, EventArgs e)
        {
            ListeyiBagla();
        }

        protected void btnTamamlananlariSil_Click(object sender, EventArgs e)
        {
            Gorevler.RemoveAll(g => g.Tamamlandi);
            ListeyiBagla();
        }

        private void ListeyiBagla()
        {
            IEnumerable<Gorev> sorgu = Gorevler;
            switch (ddlFiltre.SelectedValue)
            {
                case "aktif": sorgu = sorgu.Where(g => !g.Tamamlandi); break;
                case "tamam": sorgu = sorgu.Where(g => g.Tamamlandi); break;
            }

            gvGorevler.DataSource = sorgu
                .OrderBy(g => g.Tamamlandi)
                .ThenBy(g => g.Oncelik)
                .ThenByDescending(g => g.EklenmeTarihi)
                .ToList();
            gvGorevler.DataBind();

            int toplam = Gorevler.Count;
            int biten = Gorevler.Count(g => g.Tamamlandi);
            lblOzet.Text = string.Format("Toplam <b>{0}</b> görev · <b>{1}</b> tamamlandı · <b>{2}</b> bekliyor",
                toplam, biten, toplam - biten);
        }

        private static List<Gorev> OrnekGorevler()
        {
            return new List<Gorev>
            {
                new Gorev { Id = 1, Baslik = "GridView kontrolünü öğren", Oncelik = 1, EklenmeTarihi = DateTime.Now.AddHours(-3) },
                new Gorev { Id = 2, Baslik = "Doğrulama kontrollerini tekrar et", Oncelik = 2, EklenmeTarihi = DateTime.Now.AddHours(-2) },
                new Gorev { Id = 3, Baslik = "Projeyi GitHub'a yükle", Oncelik = 3, Tamamlandi = true, EklenmeTarihi = DateTime.Now.AddHours(-1) }
            };
        }
    }
}
