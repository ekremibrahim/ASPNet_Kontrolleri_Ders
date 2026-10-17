<%@ Page Title="Quiz Uygulaması" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QuizUygulamasi.aspx.cs" Inherits="AspKontrolleri.QuizUygulamasi" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>🎯 ASP.NET Quiz</h1>
    <p class="aciklama">MultiView/View, RadioButtonList, ViewState ve dinamik HTML üretimi.</p>

    <div class="kart">
        <asp:MultiView ID="mvQuiz" runat="server" ActiveViewIndex="0">

            <asp:View ID="vBaslangic" runat="server">
                <p>ASP.NET Web Forms bilgini <b><asp:Label ID="lblSoruSayisi" runat="server" /></b> soruluk bu testle ölç!</p>
                <div class="alan" style="max-width: 360px">
                    <asp:Label ID="lblIsim" runat="server" AssociatedControlID="txtIsim" Text="Adın" />
                    <asp:TextBox ID="txtIsim" runat="server" MaxLength="40" />
                    <asp:RequiredFieldValidator ID="rfvIsim" runat="server" ControlToValidate="txtIsim" ValidationGroup="basla"
                        Text="Başlamak için adını yaz." CssClass="hata" Display="Dynamic" />
                </div>
                <asp:Button ID="btnBasla" runat="server" Text="Teste Başla" CssClass="buton" ValidationGroup="basla" OnClick="btnBasla_Click" />
            </asp:View>

            <asp:View ID="vSoru" runat="server">
                <asp:Label ID="lblSoruNo" runat="server" CssClass="aciklama" />
                <div class="ilerleme"><asp:Panel ID="pnlIlerleme" runat="server" /></div>
                <p class="soru"><asp:Label ID="lblSoru" runat="server" /></p>
                <asp:RadioButtonList ID="rblSecenekler" runat="server" CssClass="secim-listesi" />
                <asp:RequiredFieldValidator ID="rfvSecenek" runat="server" ControlToValidate="rblSecenekler" ValidationGroup="soru"
                    Text="Lütfen bir seçenek işaretleyin." CssClass="hata" Display="Dynamic" />
                <p>
                    <asp:Button ID="btnSonraki" runat="server" Text="Sonraki Soru →" CssClass="buton" ValidationGroup="soru" OnClick="btnSonraki_Click" />
                </p>
            </asp:View>

            <asp:View ID="vSonuc" runat="server">
                <asp:Label ID="lblTebrik" runat="server" />
                <p class="buyuk-skor"><asp:Label ID="lblSkor" runat="server" /></p>
                <asp:Label ID="lblYorum" runat="server" CssClass="aciklama" />
                <h3>Cevap Anahtarı</h3>
                <asp:Literal ID="litDetay" runat="server" />
                <p>
                    <asp:Button ID="btnTekrar" runat="server" Text="Tekrar Çöz" CssClass="buton" CausesValidation="false" OnClick="btnTekrar_Click" />
                </p>
            </asp:View>

        </asp:MultiView>
    </div>
</asp:Content>
