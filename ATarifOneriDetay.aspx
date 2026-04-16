<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ATarifOneriDetay.aspx.cs" Inherits="Yemek.ATarifOneriDetay" %>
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
    <h1>ÖNERİLEN TARİF DETAYI</h1>
    <div class="card">
        <asp:Panel ID="Panel4" runat="server" CssClass="panel4">

                <div class="form-group">
                    <label>Tarif Edilen Yemek Adı</label>
                    <asp:Label ID="lblTarifAd" runat="server" Text="Label"></asp:Label>
                </div>

                <div class="form-group">
                    <label>Tarifi Öneren</label>
                    <asp:Label ID="lblTarifSahip" runat="server" Text="Label"></asp:Label>
                </div>

                <div class="form-group">
                    <label>Email Adresi</label>
                    <asp:Label ID="lblTarifSahipMail" runat="server" Text="Label"></asp:Label>
                </div>

                <div class="form-group">
                    <label>Tarif Malzemeleri</label>
                    <asp:Label ID="lblTarifMalzeme" runat="server" Text="Label"></asp:Label>
                </div>

                <div class="form-group">
                    <label>Tarifin Yapılışı</label>
                    <asp:Label ID="lblTarifYapilis" runat="server" Text="Label"></asp:Label>
                </div>

                <div class="form-group">
                    <label>Onay Durumu</label>
                    <asp:CheckBox ID="CheckBoxOnay" runat="server" />
                </div>

                <asp:Button ID="btnOnayla"
                    runat="server"
                    Text="Onay Durumunu Güncelle"
                    CssClass="btn-primary" OnClick="btnOnayla_Click" />

        </asp:Panel>
    </div>
</asp:Content>
