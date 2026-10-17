<%@ Page Title="Yapılacaklar Listesi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="YapilacaklarListesi.aspx.cs" Inherits="AspKontrolleri.YapilacaklarListesi" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>✅ Yapılacaklar Listesi</h1>
    <p class="aciklama">GridView, ButtonField, RowCommand, RowDataBound ve Session ile durum yönetimi.</p>

    <div class="kart">
        <div class="satir">
            <div class="alan" style="flex: 3 1 260px">
                <asp:Label ID="lblGorev" runat="server" AssociatedControlID="txtGorev" Text="Yeni görev" />
                <asp:TextBox ID="txtGorev" runat="server" MaxLength="120" placeholder="Örn: ASP.NET ödevini bitir" />
            </div>
            <div class="alan">
                <asp:Label ID="lblOncelik" runat="server" AssociatedControlID="ddlOncelik" Text="Öncelik" />
                <asp:DropDownList ID="ddlOncelik" runat="server">
                    <asp:ListItem Value="1" Text="Yüksek" />
                    <asp:ListItem Value="2" Text="Orta" Selected="True" />
                    <asp:ListItem Value="3" Text="Düşük" />
                </asp:DropDownList>
            </div>
            <div class="alan" style="flex: 0 0 auto">
                <asp:Button ID="btnEkle" runat="server" Text="Ekle" CssClass="buton" ValidationGroup="ekle" OnClick="btnEkle_Click" />
            </div>
        </div>
        <asp:RequiredFieldValidator ID="rfvGorev" runat="server" ControlToValidate="txtGorev" ValidationGroup="ekle"
            Text="Görev metni boş olamaz." CssClass="hata" Display="Dynamic" />
    </div>

    <div class="kart">
        <div class="satir" style="justify-content: space-between; align-items: center">
            <asp:Label ID="lblOzet" runat="server" />
            <div style="display: flex; gap: 8px; align-items: center">
                <asp:DropDownList ID="ddlFiltre" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFiltre_SelectedIndexChanged" Width="160px">
                    <asp:ListItem Value="tumu" Text="Tümü" />
                    <asp:ListItem Value="aktif" Text="Bekleyenler" />
                    <asp:ListItem Value="tamam" Text="Tamamlananlar" />
                </asp:DropDownList>
                <asp:Button ID="btnTamamlananlariSil" runat="server" Text="Tamamlananları Temizle" CssClass="buton ikincil kucuk"
                    OnClick="btnTamamlananlariSil_Click" OnClientClick="return confirm('Tamamlanan görevler silinsin mi?');" />
            </div>
        </div>

        <asp:GridView ID="gvGorevler" runat="server" AutoGenerateColumns="false" DataKeyNames="Id"
            CssClass="tablo" GridLines="None" EmptyDataText="Gösterilecek görev yok. Yukarıdan yeni bir görev ekleyin."
            OnRowCommand="gvGorevler_RowCommand" OnRowDataBound="gvGorevler_RowDataBound">
            <Columns>
                <asp:BoundField DataField="Baslik" HeaderText="Görev" HtmlEncode="true" />
                <asp:TemplateField HeaderText="Öncelik">
                    <ItemTemplate>
                        <span class='oncelik-<%# Eval("Oncelik") %>'><%# Eval("OncelikMetin") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="EklenmeTarihi" HeaderText="Eklenme" DataFormatString="{0:dd.MM.yyyy HH:mm}" />
                <asp:BoundField DataField="Durum" HeaderText="Durum" />
                <asp:ButtonField CommandName="Degistir" Text="Durum Değiştir" ButtonType="Button" ControlStyle-CssClass="buton kucuk" />
                <asp:ButtonField CommandName="Sil" Text="Sil" ButtonType="Button" ControlStyle-CssClass="buton tehlike kucuk" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
