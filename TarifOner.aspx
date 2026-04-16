<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="TarifOner.aspx.cs" Inherits="Yemek.TarifOner" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        body {
    background-color: #f4f6f8;
    font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
}

.tarif-container {
    width: 520px;
    margin: 50px auto;
    background: #ffffff;
    padding: 30px 35px;
    border-radius: 10px;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
}

.tarif-title {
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

.form-control {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #dcdde1;
    border-radius: 6px;
    font-size: 14px;
    transition: border-color 0.3s, box-shadow 0.3s;
}

.form-control:focus {
    border-color: #3498db;
    box-shadow: 0 0 0 2px rgba(52, 152, 219, 0.15);
    outline: none;
}

.textarea {
    min-height: 120px;
    resize: vertical;
}

.file-upload {
    padding: 7px;
}

.text-center {
    text-align: center;
    margin-top: 25px;
}

.btn-primary {
    background-color: #3498db;
    color: #ffffff;
    border: none;
    padding: 12px 30px;
    font-size: 15px;
    border-radius: 25px;
    cursor: pointer;
    transition: background-color 0.3s, transform 0.2s;
}

.btn-primary:hover {
    background-color: #2980b9;
    transform: translateY(-1px);
}

    </style>

    <h1 class="tarif-title">TARİF ÖNER</h1>

    <div class="tarif-container">

    <div class="form-group">
        <label>Yemek Adı</label>
        <asp:TextBox ID="txtTarifAd" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Malzeme</label>
        <asp:TextBox ID="txtMalzemeler" runat="server" CssClass="form-control" TextMode="MultiLine"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Yapılışı</label>
        <asp:TextBox ID="txtYapilis" runat="server"
            TextMode="MultiLine"
            CssClass="form-control textarea">
        </asp:TextBox>
    </div>

    <div class="form-group">
        <label>Resim</label>
        <asp:FileUpload ID="FileUploadResim" runat="server" CssClass="form-control file-upload" />
    </div>

    <div class="form-group">
        <label>Öneren Ad Soyad</label>
        <asp:TextBox ID="txtTarifOneren" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Email</label>
        <asp:TextBox ID="txtMailAdresi" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group text-center">
        <asp:Button ID="btnTarifOner"
            runat="server"
            Text="Tarif Öner"
            CssClass="btn-primary"
            OnClick="btnTarifOner_Click" />
    </div>
</div>

</asp:Content>
