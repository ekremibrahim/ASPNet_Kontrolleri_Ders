<%@ Page Title="Hesap Makinesi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="HesapMakinesi.aspx.cs" Inherits="AspKontrolleri.HesapMakinesi" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>🧮 Hesap Makinesi</h1>
    <p class="aciklama">TextBox, DropDownList, Button, Label ve ListBox kontrolleri.</p>

    <div class="kart">
        <div class="satir">
            <div class="alan">
                <asp:Label ID="lblSayi1" runat="server" AssociatedControlID="txtSayi1" Text="1. Sayı" />
                <asp:TextBox ID="txtSayi1" runat="server" placeholder="Örn: 12,5" />
            </div>
            <div class="alan" style="flex: 0 1 140px">
                <asp:Label ID="lblIslem" runat="server" AssociatedControlID="ddlIslem" Text="İşlem" />
                <asp:DropDownList ID="ddlIslem" runat="server">
                    <asp:ListItem Value="+" Text="+ Toplama" />
                    <asp:ListItem Value="-" Text="− Çıkarma" />
                    <asp:ListItem Value="*" Text="× Çarpma" />
                    <asp:ListItem Value="/" Text="÷ Bölme" />
                    <asp:ListItem Value="%" Text="% Mod" />
                    <asp:ListItem Value="^" Text="^ Üs" />
                </asp:DropDownList>
            </div>
            <div class="alan">
                <asp:Label ID="lblSayi2" runat="server" AssociatedControlID="txtSayi2" Text="2. Sayı" />
                <asp:TextBox ID="txtSayi2" runat="server" placeholder="Örn: 3" />
            </div>
        </div>

        <asp:Button ID="btnHesapla" runat="server" Text="Hesapla" CssClass="buton" OnClick="btnHesapla_Click" />
        <asp:Button ID="btnTemizle" runat="server" Text="Geçmişi Temizle" CssClass="buton ikincil" OnClick="btnTemizle_Click" />

        <asp:Label ID="lblSonuc" runat="server" CssClass="sonuc" />
    </div>

    <div class="kart">
        <h3>İşlem Geçmişi</h3>
        <asp:ListBox ID="lstGecmis" runat="server" CssClass="liste-kutusu" />
        <p class="aciklama">
            Toplam işlem: <asp:Label ID="lblIslemSayisi" runat="server" Text="0" />
        </p>
    </div>
</asp:Content>
