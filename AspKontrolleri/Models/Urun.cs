using System;
using System.Collections.Generic;

namespace AspKontrolleri.Models
{
    public class Urun
    {
        public int Id { get; set; }
        public string Ad { get; set; }
        public string Kategori { get; set; }
        public decimal Fiyat { get; set; }
        public string Gorsel { get; set; }

        /// <summary>Örnek veritabanı yerine kullanılan sabit ürün listesi.</summary>
        public static readonly IList<Urun> Tumu = new List<Urun>
        {
            new Urun { Id = 1,  Ad = "Dizüstü Bilgisayar", Kategori = "Elektronik", Fiyat = 32999.90m, Gorsel = "💻" },
            new Urun { Id = 2,  Ad = "Kablosuz Kulaklık",  Kategori = "Elektronik", Fiyat = 1899.00m,  Gorsel = "🎧" },
            new Urun { Id = 3,  Ad = "Akıllı Saat",        Kategori = "Elektronik", Fiyat = 4499.50m,  Gorsel = "⌚" },
            new Urun { Id = 4,  Ad = "C# ile Programlama", Kategori = "Kitap",      Fiyat = 349.00m,   Gorsel = "📘" },
            new Urun { Id = 5,  Ad = "ASP.NET Rehberi",    Kategori = "Kitap",      Fiyat = 289.90m,   Gorsel = "📗" },
            new Urun { Id = 6,  Ad = "Algoritmalar",       Kategori = "Kitap",      Fiyat = 415.00m,   Gorsel = "📙" },
            new Urun { Id = 7,  Ad = "Sırt Çantası",       Kategori = "Aksesuar",   Fiyat = 799.00m,   Gorsel = "🎒" },
            new Urun { Id = 8,  Ad = "Termos",             Kategori = "Aksesuar",   Fiyat = 459.00m,   Gorsel = "🥤" },
            new Urun { Id = 9,  Ad = "Spor Ayakkabı",      Kategori = "Giyim",      Fiyat = 2599.00m,  Gorsel = "👟" },
            new Urun { Id = 10, Ad = "Kapüşonlu Sweatshirt", Kategori = "Giyim",    Fiyat = 949.90m,   Gorsel = "🧥" }
        };
    }

    [Serializable]
    public class SepetSatiri
    {
        public int UrunId { get; set; }
        public string Ad { get; set; }
        public decimal BirimFiyat { get; set; }
        public int Adet { get; set; }

        public decimal Tutar
        {
            get { return BirimFiyat * Adet; }
        }
    }
}
