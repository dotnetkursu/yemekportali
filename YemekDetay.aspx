<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="YemekDetay.aspx.cs" Inherits="Yemek.WebForm1" %>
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

    </style>
            <h1 class="page-title">YEMEK DETAY</h1>
    <div class="page-container">

        <!-- Yemek Detay -->
        <div class="card">
            <div class="food-title">
                <asp:Label ID="lblData" runat="server" />
            </div>
            <br />
            <asp:Image ID="Image1" ImageUrl="" Width="650px" Height="450px" runat="server" />
        </div>

        <!-- Yorumlar -->
        <div class="card">
            <h2 class="section-title">Yorumlar</h2>

            <asp:DataList ID="DataList2" runat="server" CssClass="comment-list">
                <ItemTemplate>
                    <div class="comment-item">
                        <div class="comment-header">
                            <span class="comment-name">
                                <%# Eval("YorumAdSoyad") %>
                            </span>
                            <span class="comment-date">
                                <%# Eval("YorumTarih") %>
                            </span>
                        </div>

                        <div class="comment-body">
                            <%# Eval("YorumIcerik") %>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>

        <!-- Yorum Ekle -->
        <div class="card">
            <h2 class="section-title">Yorum Ekle</h2>

            <div class="form-group">
                <label>Adın Soyadın</label>
                <asp:TextBox ID="txtYorumAdSoyad" runat="server" CssClass="form-input" />
            </div>

            <div class="form-group">
                <label>Email Adresin</label>
                <asp:TextBox ID="txtYorumMail" runat="server" CssClass="form-input" TextMode="Email" />
            </div>

            <div class="form-group">
                <label>Yorumun</label>
                <asp:TextBox ID="txtYorumİcerik" runat="server"
                    CssClass="form-input form-textarea"
                    TextMode="MultiLine" />
            </div>

            <asp:Button ID="btnYorumEkle"
                runat="server"
                Text="Yorum Ekle"
                CssClass="btn-primary"
                OnClick="btnYorumEkle_Click" />
        </div>

    </div>

</asp:Content>

