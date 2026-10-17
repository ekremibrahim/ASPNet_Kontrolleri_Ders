<%@ Page Title="Ana Sayfa" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AspKontrolleri._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>ASP.NET Web Forms Kontrolleri</h1>
    <p class="aciklama">Her biri farklı sunucu kontrollerini öğreten 5 uygulamalı mini proje.</p>

    <div class="izgara">
        <a class="kart proje-kart" href="HesapMakinesi.aspx">
            <div class="ikon">🧮</div>
            <h3>Hesap Makinesi</h3>
            <p>İki sayı ile dört işlem, mod ve üs alma; işlem geçmişi.</p>
            <span class="etiket">TextBox</span><span class="etiket">DropDownList</span><span class="etiket">ListBox</span>
        </a>
        <a class="kart proje-kart" href="KayitFormu.aspx">
            <div class="ikon">📝</div>
            <h3>Üye Kayıt Formu</h3>
            <p>Doğrulama kontrolleri ile eksiksiz bir kayıt formu.</p>
            <span class="etiket">Validators</span><span class="etiket">Calendar</span><span class="etiket">CheckBoxList</span>
        </a>
        <a class="kart proje-kart" href="YapilacaklarListesi.aspx">
            <div class="ikon">✅</div>
            <h3>Yapılacaklar Listesi</h3>
            <p>Görev ekleme, tamamlama, silme ve filtreleme.</p>
            <span class="etiket">GridView</span><span class="etiket">Session</span><span class="etiket">RowCommand</span>
        </a>
        <a class="kart proje-kart" href="UrunKatalogu.aspx">
            <div class="ikon">🛒</div>
            <h3>Ürün Kataloğu &amp; Sepet</h3>
            <p>Kategori filtresi, arama ve alışveriş sepeti.</p>
            <span class="etiket">Repeater</span><span class="etiket">ItemCommand</span><span class="etiket">Session</span>
        </a>
        <a class="kart proje-kart" href="QuizUygulamasi.aspx">
            <div class="ikon">🎯</div>
            <h3>Quiz Uygulaması</h3>
            <p>ASP.NET bilgini ölç; adım adım sorular ve sonuç ekranı.</p>
            <span class="etiket">MultiView</span><span class="etiket">RadioButtonList</span><span class="etiket">ViewState</span>
        </a>
    </div>
</asp:Content>
