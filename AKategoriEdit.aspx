<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AKategoriEdit.aspx.cs" Inherits="Yemek.AKategoriEdit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        body {
            background-color: #f4f6f8;
            font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
        }

        .page-container {
            max-width: 900px;
            margin: 40px auto;
            padding: 0 15px;
        }

        .card {
            background: #ffffff;
            border-radius: 14px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.08);
        }

        .page-title {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
            letter-spacing: 1px;
        }

        .food-title {
            text-align: center;
            font-size: 20px;
            font-weight: 600;
            color: #3498db;
        }

        .section-title {
            font-size: 22px;
            margin-bottom: 20px;
            border-left: 5px solid #3498db;
            padding-left: 10px;
        }

        /* Yorumlar */
        .comment-list {
            width: 100%;
        }

        .comment-item {
            padding: 15px;
            border-bottom: 1px solid #e5e9f0;
        }

        .comment-item:hover {
            background-color: #ecf0f1;
        }

        .comment-item:last-child {
            border-bottom: none;
        }

        .comment-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
        }

        .comment-name {
            font-weight: 600;
            color: #34495e;
        }

        .comment-date {
            font-size: 13px;
            color: #95a5a6;
        }

        .comment-body {
            font-size: 15px;
            line-height: 1.6;
        }

        /* Form */
        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
        }

        .form-input {
            width: 100%;
            padding: 11px 14px;
            border-radius: 10px;
            border: 1px solid #dcdfe6;
            font-size: 14px;
            transition: 0.3s ease;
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

        /* Button */
        .btn-primary {
            padding: 12px 28px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: #ffffff;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #2980b9, #1f618d);
        }

        .section-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .section-actions {
            display: flex;
            gap: 10px;
        }

        .image-button {
            width:16px;
            height:auto;
        }
    </style>

    <h1 class="page-title">KATEGORİ GÜNCELLE</h1>
    <div class="page-container">
    <div class="card">
    <asp:Panel ID="Panel4" runat="server" CssClass="page-container">


        <h2 class="section-title"><asp:Label ID="lblKategoriAd" runat="server" Text="Label"></asp:Label></h2>

        <!-- Kategori Adı -->
        <div class="form-group">
            <label for="txtKategoriAd">Kategori Adı</label>
            <asp:TextBox 
                ID="txtKategoriAd" 
                runat="server" 
                CssClass="form-input" />
        </div>

        <!-- Kategori Adet -->
        <div class="form-group">
            <label for="txtKategoriAdet">Kategori Adet</label>
            <asp:TextBox 
                ID="txtKategoriAdet" 
                runat="server" 
                CssClass="form-input" />
        </div>

        <!-- Kategori Resim -->
        <div class="form-group">
            <label for="FileUpload1">Kategori Resim</label>
            <asp:FileUpload 
                ID="FileUpload1" 
                runat="server" 
                CssClass="form-input" />
        </div>

        <!-- Buton -->
        <div style="margin-top:20px; text-align:right;">
            <asp:Button 
                ID="btnKategoriGuncelle"
                runat="server"
                Text="Kategori Güncelle"
                CssClass="btn-primary"
                OnClick="btnKategoriGuncelle_Click" />
        </div>


</asp:Panel>
    </div>
    </div>

</asp:Content>
