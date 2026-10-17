using System;

namespace AspKontrolleri.Models
{
    [Serializable]
    public class Gorev
    {
        public int Id { get; set; }
        public string Baslik { get; set; }

        /// <summary>1 = Yüksek, 2 = Orta, 3 = Düşük</summary>
        public int Oncelik { get; set; }

        public bool Tamamlandi { get; set; }
        public DateTime EklenmeTarihi { get; set; }

        public string OncelikMetin
        {
            get
            {
                switch (Oncelik)
                {
                    case 1: return "Yüksek";
                    case 2: return "Orta";
                    default: return "Düşük";
                }
            }
        }

        public string Durum
        {
            get { return Tamamlandi ? "✔ Tamamlandı" : "⏳ Bekliyor"; }
        }
    }
}
