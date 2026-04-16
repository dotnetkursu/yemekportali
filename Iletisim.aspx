<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="Iletisim.aspx.cs" Inherits="Yemek.Iletisim" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style>
        body {
     background-color: #f4f6f8;
 font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
}

.contact-container {
    width: 100%;
    max-width: 500px;
    margin: 50px auto;
    padding: 30px;
    background: #ffffff;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
}

.page-title {
    text-align: center;
margin-bottom: 30px;
color: #2c3e50;
letter-spacing: 1px;
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
    color: #34495e;
}

.form-input {
    width: 100%;
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid #dcdfe6;
    font-size: 14px;
    transition: all 0.3s ease;
}

.form-input:focus {
    outline: none;
    border-color: #3498db;
    box-shadow: 0 0 0 2px rgba(52, 152, 219, 0.15);
}

.form-textarea {
    min-height: 120px;
    resize: vertical;
}

.btn-submit {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(135deg, #3498db, #2980b9);
    color: #ffffff;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.3s ease;
}

.btn-submit:hover {
    background: linear-gradient(135deg, #2980b9, #1f6391);
}

    </style>
    <h1 class="page-title">İLETİŞİM</h1>
    <div class="contact-container">

    <div class="form-group">
        <label>Ad Soyad</label>
        <asp:TextBox ID="txtAdSoyad" runat="server" CssClass="form-input" />
    </div>

    <div class="form-group">
        <label>Email</label>
        <asp:TextBox ID="txtMail" runat="server" CssClass="form-input" TextMode="Email" />
    </div>

    <div class="form-group">
        <label>Konu</label>
        <asp:TextBox ID="txtKonu" runat="server" CssClass="form-input" />
    </div>

    <div class="form-group">
        <label>Mesaj</label>
        <asp:TextBox ID="txtMesaj" runat="server"
            CssClass="form-input form-textarea"
            TextMode="MultiLine" />
    </div>

    <asp:Button ID="btnGonder"
        runat="server"
        Text="Gönder"
        CssClass="btn-submit"
        OnClick="btnGonder_Click" />
</div>

</asp:Content>
