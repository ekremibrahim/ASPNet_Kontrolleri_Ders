<%@ Page Title="Üye Kayıt Formu" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="KayitFormu.aspx.cs" Inherits="AspKontrolleri.KayitFormu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>📝 Üye Kayıt Formu</h1>
    <p class="aciklama">RequiredField, RegularExpression, Compare, Range ve Custom doğrulayıcılar; Calendar, RadioButtonList, CheckBoxList.</p>

    <asp:Panel ID="pnlForm" runat="server" CssClass="kart">
        <asp:ValidationSummary ID="vsOzet" runat="server" CssClass="ozet-hata"
            HeaderText="Lütfen aşağıdaki hataları düzeltin:" DisplayMode="BulletList" />

        <div class="satir">
            <div class="alan">
                <asp:Label ID="lblAd" runat="server" AssociatedControlID="txtAd" Text="Ad *" />
                <asp:TextBox ID="txtAd" runat="server" MaxLength="50" />
                <asp:RequiredFieldValidator ID="rfvAd" runat="server" ControlToValidate="txtAd"
                    ErrorMessage="Ad zorunludur." Text="Ad boş bırakılamaz." CssClass="hata" Display="Dynamic" />
            </div>
            <div class="alan">
                <asp:Label ID="lblSoyad" runat="server" AssociatedControlID="txtSoyad" Text="Soyad *" />
                <asp:TextBox ID="txtSoyad" runat="server" MaxLength="50" />
                <asp:RequiredFieldValidator ID="rfvSoyad" runat="server" ControlToValidate="txtSoyad"
                    ErrorMessage="Soyad zorunludur." Text="Soyad boş bırakılamaz." CssClass="hata" Display="Dynamic" />
            </div>
        </div>

        <div class="satir">
            <div class="alan">
                <asp:Label ID="lblEposta" runat="server" AssociatedControlID="txtEposta" Text="E-posta *" />
                <asp:TextBox ID="txtEposta" runat="server" TextMode="Email" />
                <asp:RequiredFieldValidator ID="rfvEposta" runat="server" ControlToValidate="txtEposta"
                    ErrorMessage="E-posta zorunludur." Text="E-posta boş bırakılamaz." CssClass="hata" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revEposta" runat="server" ControlToValidate="txtEposta"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Geçerli bir e-posta adresi girin." Text="Geçersiz e-posta." CssClass="hata" Display="Dynamic" />
            </div>
            <div class="alan">
                <asp:Label ID="lblTelefon" runat="server" AssociatedControlID="txtTelefon" Text="Telefon" />
                <asp:TextBox ID="txtTelefon" runat="server" placeholder="05xx xxx xx xx" />
                <asp:RegularExpressionValidator ID="revTelefon" runat="server" ControlToValidate="txtTelefon"
                    ValidationExpression="^0?5\d{2}\s?\d{3}\s?\d{2}\s?\d{2}$"
                    ErrorMessage="Telefon 05xx xxx xx xx biçiminde olmalı." Text="Geçersiz telefon." CssClass="hata" Display="Dynamic" />
            </div>
        </div>

        <div class="satir">
            <div class="alan">
                <asp:Label ID="lblSifre" runat="server" AssociatedControlID="txtSifre" Text="Şifre *" />
                <asp:TextBox ID="txtSifre" runat="server" TextMode="Password" />
                <asp:RequiredFieldValidator ID="rfvSifre" runat="server" ControlToValidate="txtSifre"
                    ErrorMessage="Şifre zorunludur." Text="Şifre boş bırakılamaz." CssClass="hata" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revSifre" runat="server" ControlToValidate="txtSifre"
                    ValidationExpression="^(?=.*\d)(?=.*[a-zA-Z]).{8,}$"
                    ErrorMessage="Şifre en az 8 karakter olmalı, harf ve rakam içermelidir." Text="Şifre çok zayıf." CssClass="hata" Display="Dynamic" />
            </div>
            <div class="alan">
                <asp:Label ID="lblSifreTekrar" runat="server" AssociatedControlID="txtSifreTekrar" Text="Şifre (Tekrar) *" />
                <asp:TextBox ID="txtSifreTekrar" runat="server" TextMode="Password" />
                <asp:CompareValidator ID="cvSifre" runat="server" ControlToValidate="txtSifreTekrar" ControlToCompare="txtSifre"
                    ErrorMessage="Şifreler eşleşmiyor." Text="Şifreler eşleşmiyor." CssClass="hata" Display="Dynamic" />
            </div>
        </div>

        <div class="satir">
            <div class="alan">
                <asp:Label ID="lblYas" runat="server" AssociatedControlID="txtYas" Text="Yaş *" />
                <asp:TextBox ID="txtYas" runat="server" TextMode="Number" />
                <asp:RequiredFieldValidator ID="rfvYas" runat="server" ControlToValidate="txtYas"
                    ErrorMessage="Yaş zorunludur." Text="Yaş boş bırakılamaz." CssClass="hata" Display="Dynamic" />
                <asp:RangeValidator ID="rvYas" runat="server" ControlToValidate="txtYas" Type="Integer"
                    MinimumValue="18" MaximumValue="99"
                    ErrorMessage="Yaş 18 ile 99 arasında olmalıdır." Text="18-99 arası olmalı." CssClass="hata" Display="Dynamic" />
            </div>
            <div class="alan">
                <asp:Label ID="lblSehir" runat="server" AssociatedControlID="ddlSehir" Text="Şehir *" />
                <asp:DropDownList ID="ddlSehir" runat="server">
                    <asp:ListItem Value="" Text="-- Şehir seçin --" />
                    <asp:ListItem Text="İstanbul" />
                    <asp:ListItem Text="Ankara" />
                    <asp:ListItem Text="İzmir" />
                    <asp:ListItem Text="Bursa" />
                    <asp:ListItem Text="Antalya" />
                    <asp:ListItem Text="Konya" />
                    <asp:ListItem Text="Diğer" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvSehir" runat="server" ControlToValidate="ddlSehir" InitialValue=""
                    ErrorMessage="Şehir seçmelisiniz." Text="Şehir seçin." CssClass="hata" Display="Dynamic" />
            </div>
        </div>

        <div class="alan">
            <span class="baslik">Cinsiyet *</span>
            <asp:RadioButtonList ID="rblCinsiyet" runat="server" RepeatDirection="Horizontal" CssClass="secim-listesi">
                <asp:ListItem Text="Kadın" />
                <asp:ListItem Text="Erkek" />
                <asp:ListItem Text="Belirtmek istemiyorum" />
            </asp:RadioButtonList>
            <asp:RequiredFieldValidator ID="rfvCinsiyet" runat="server" ControlToValidate="rblCinsiyet"
                ErrorMessage="Cinsiyet seçmelisiniz." Text="Bir seçenek işaretleyin." CssClass="hata" Display="Dynamic" />
        </div>

        <div class="alan">
            <span class="baslik">İlgi Alanları (en az bir tane)</span>
            <asp:CheckBoxList ID="cblIlgi" runat="server" RepeatColumns="3" CssClass="secim-listesi">
                <asp:ListItem Text="Yazılım" />
                <asp:ListItem Text="Tasarım" />
                <asp:ListItem Text="Spor" />
                <asp:ListItem Text="Müzik" />
                <asp:ListItem Text="Kitap" />
                <asp:ListItem Text="Seyahat" />
            </asp:CheckBoxList>
            <asp:CustomValidator ID="cvIlgi" runat="server" OnServerValidate="cvIlgi_ServerValidate"
                ErrorMessage="En az bir ilgi alanı seçin." Text="En az bir seçim yapın." CssClass="hata" Display="Dynamic" />
        </div>

        <div class="alan">
            <span class="baslik">Doğum Tarihi</span>
            <asp:Calendar ID="calDogum" runat="server" OnSelectionChanged="calDogum_SelectionChanged"
                FirstDayOfWeek="Monday" NextPrevFormat="ShortMonth" BorderColor="#e5e7eb" CellPadding="4">
                <SelectedDayStyle BackColor="#4f46e5" ForeColor="White" />
                <TodayDayStyle BackColor="#eef2ff" />
                <TitleStyle BackColor="#f9fafb" Font-Bold="true" />
            </asp:Calendar>
            <asp:Label ID="lblSecilenTarih" runat="server" CssClass="aciklama" />
        </div>

        <div class="alan">
            <asp:CheckBox ID="chkSozlesme" runat="server" Text=" Kullanım koşullarını okudum ve kabul ediyorum *" />
            <asp:CustomValidator ID="cvSozlesme" runat="server" OnServerValidate="cvSozlesme_ServerValidate"
                ErrorMessage="Kullanım koşullarını kabul etmelisiniz." Text="Onay gerekli." CssClass="hata" Display="Dynamic" />
        </div>

        <asp:Button ID="btnKaydet" runat="server" Text="Kayıt Ol" CssClass="buton" OnClick="btnKaydet_Click" />
    </asp:Panel>

    <asp:Panel ID="pnlSonuc" runat="server" CssClass="kart" Visible="false">
        <div class="bilgi">🎉 Kayıt başarıyla tamamlandı!</div>
        <asp:Literal ID="litOzet" runat="server" />
        <asp:Button ID="btnYeniKayit" runat="server" Text="Yeni Kayıt" CssClass="buton ikincil"
            CausesValidation="false" OnClick="btnYeniKayit_Click" />
    </asp:Panel>
</asp:Content>
