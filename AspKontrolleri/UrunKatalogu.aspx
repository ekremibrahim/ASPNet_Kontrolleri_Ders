<%@ Page Title="Ürün Kataloğu" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UrunKatalogu.aspx.cs" Inherits="AspKontrolleri.UrunKatalogu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>🛒 Ürün Kataloğu &amp; Sepet</h1>
    <p class="aciklama">Repeater, ItemCommand, AutoPostBack DropDownList ve Session tabanlı alışveriş sepeti.</p>

    <div class="kart">
        <asp:Panel ID="pnlArama" runat="server" CssClass="satir" DefaultButton="btnAra">
            <div class="alan">
                <asp:Label ID="lblKategori" runat="server" AssociatedControlID="ddlKategori" Text="Kategori" />
                <asp:DropDownList ID="ddlKategori" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Filtrele" />
            </div>
            <div class="alan" style="flex: 2 1 240px">
                <asp:Label ID="lblAra" runat="server" AssociatedControlID="txtAra" Text="Ürün ara" />
                <asp:TextBox ID="txtAra" runat="server" placeholder="Ürün adı..." />
            </div>
            <div class="alan" style="flex: 0 0 auto">
                <asp:Button ID="btnAra" runat="server" Text="Ara" CssClass="buton" OnClick="Filtrele" />
            </div>
        </asp:Panel>
    </div>

    <div class="katalog">
        <div>
            <asp:Label ID="lblSonucSayisi" runat="server" CssClass="aciklama" />
            <div class="izgara" style="margin-top: 10px">
                <asp:Repeater ID="rptUrunler" runat="server" OnItemCommand="rptUrunler_ItemCommand">
                    <ItemTemplate>
                        <div class="kart urun">
                            <div class="gorsel"><%# Eval("Gorsel") %></div>
                            <h4><%#: Eval("Ad") %></h4>
                            <span class="kategori"><%#: Eval("Kategori") %></span>
                            <span class="fiyat"><%# Eval("Fiyat", "{0:C}") %></span>
                            <asp:Button ID="btnSepeteEkle" runat="server" Text="Sepete Ekle" CssClass="buton kucuk"
                                CommandName="Ekle" CommandArgument='<%# Eval("Id") %>' />
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <asp:Label ID="lblBulunamadi" runat="server" Visible="false" CssClass="aciklama"
                Text="Aramanıza uygun ürün bulunamadı." />
        </div>

        <aside class="kart" style="align-self: start">
            <h3 style="margin-top: 0">Sepetim</h3>
            <asp:Repeater ID="rptSepet" runat="server" OnItemCommand="rptSepet_ItemCommand">
                <ItemTemplate>
                    <div class="sepet-satir">
                        <div>
                            <div><%#: Eval("Ad") %></div>
                            <small class="aciklama"><%# Eval("Adet") %> × <%# Eval("BirimFiyat", "{0:C}") %></small>
                        </div>
                        <div style="display: flex; gap: 4px">
                            <asp:LinkButton ID="lnkAzalt" runat="server" CommandName="Azalt" CommandArgument='<%# Eval("UrunId") %>'
                                CssClass="buton ikincil kucuk" Text="−" />
                            <asp:LinkButton ID="lnkArttir" runat="server" CommandName="Arttir" CommandArgument='<%# Eval("UrunId") %>'
                                CssClass="buton ikincil kucuk" Text="+" />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Label ID="lblSepetBos" runat="server" CssClass="aciklama" Text="Sepetiniz boş." />
            <div class="sepet-toplam">Toplam: <asp:Label ID="lblToplam" runat="server" /></div>
            <asp:Button ID="btnSepetiBosalt" runat="server" Text="Sepeti Boşalt" CssClass="buton tehlike kucuk" OnClick="btnSepetiBosalt_Click" />
            <asp:Button ID="btnSiparis" runat="server" Text="Siparişi Tamamla" CssClass="buton kucuk" OnClick="btnSiparis_Click" />
            <asp:Label ID="lblMesaj" runat="server" />
        </aside>
    </div>
</asp:Content>
