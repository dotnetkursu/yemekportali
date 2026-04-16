<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="WebForm3.aspx.cs" Inherits="Yemek.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h1>İletişim Formu</h1>
<h4>Adın Soyadın:</h4><asp:TextBox ID="txtAdSoyad" runat="server"></asp:TextBox>

<h4>Email Adresin:</h4><asp:TextBox ID="txtMail" runat="server"></asp:TextBox>

<h4>Mesajın:</h4><asp:TextBox ID="txtMesaj" runat="server" TextMode="MultiLine"></asp:TextBox>
    
<asp:Button ID="btnYorumEkle" runat="server" Text="Yorum Ekle" OnClick="btnYorumEkle_Click" />
</asp:Content>
