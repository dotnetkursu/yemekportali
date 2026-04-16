<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AYemekler.aspx.cs" Inherits="Yemek.AYemekler" %>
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
        width: 200px;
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
        width: 16px;
        height: auto;
        margin: 10px;
    }
</style>
    <h1 class="page-title">YEMEKLER</h1>
    <div class="page-container">

        <!-- Yorumlar -->
        <div class="card">
            <asp:Panel ID="Panel1" runat="server" CssClass="panel1">
                <div class="section-header">
                    <h2 class="section-title">YEMEK LİSTESİ</h2>

                    <div class="section-actions">
                        <asp:ImageButton ID="ImageButton1" runat="server" CssClass="image-button"
                            ImageUrl="~/assets/icons/Hopstarter-Button-Button-Add.16.png"
                            OnClick="ImageButton1_Click" />

                        <asp:ImageButton ID="ImageButton2" runat="server" CssClass="image-button"
                            ImageUrl="~/assets/icons/Hopstarter-Button-Button-Close.16.png"
                            OnClick="ImageButton2_Click" />
                    </div>
                </div>
            </asp:Panel>
            <asp:Panel ID="Panel2" runat="server" CssClass="panel2">
                <asp:DataList ID="DataList2" runat="server" CssClass="comment-list">
                    <ItemTemplate>
                        <div class="comment-item">
                            <div class="comment-header">
                                <span class="comment-name">
                                    <%# Eval("YemekAd") %>
                                </span>
                                <span class="comment-date">
                                    <img src="Uploads/<%# Eval("YemekResmi") %>" style="width:100px;" />
                                    <%--<asp:Image ID="Image1" ImageUrl='Uploads/<%# Eval("YemekResmi") %>' runat="server" />--%>
                                </span>
                                <span class="comment-date">
                                    <a href="AYemekEdit.aspx?id=<%# Eval("YemekId") %>"><img src="assets/icons/Custom-Icon-Design-Pretty-Office-10-Pencil.16.png" style="width:16px; height:16px" /></a> 
                                    <a href="AYemekler.aspx?id=<%# Eval("YemekId") %>&islem=sil"><img src="assets/icons/Hopstarter-Button-Button-Delete.16.png" style="width:16px; height:16px" /></a> 
                                </span>
                            </div>

                            <%--<div class="comment-body">
                                <b>Yemek Puanı: </b><%# Eval("YemekPuan") %>
                            </div>--%>
                        </div>
                    </ItemTemplate>
                </asp:DataList>
            </asp:Panel>
        </div>
        <div class="card">
            <asp:Panel ID="Panel3" runat="server" CssClass="panel3">
                <div class="section-header">
                    <h2 class="section-title">YEMEK EKLE
                    </h2>

                    <div class="section-actions">
                        <asp:ImageButton ID="ImageButton3" runat="server" CssClass="image-button"
                            ImageUrl="~/assets/icons/Hopstarter-Button-Button-Add.16.png"
                            OnClick="ImageButton3_Click" />

                        <asp:ImageButton ID="ImageButton4" runat="server" CssClass="image-button"
                            ImageUrl="~/assets/icons/Hopstarter-Button-Button-Close.16.png"
                            OnClick="ImageButton4_Click" />
                    </div>
                </div>
            </asp:Panel>
            <asp:Panel ID="Panel4" runat="server" CssClass="panel4">

                    <div class="form-group">
                        <label>Yemek Kategori</label>
                        <asp:DropDownList 
                            ID="DropDownListKategori" 
                            runat="server" 
                            CssClass="form-input">
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Yemek Adı</label>
                        <asp:TextBox ID="txtYemekAd" runat="server" CssClass="form-input" />
                    </div>

                    <div class="form-group">
                        <label>Yemek Malzeme</label>
                        <asp:TextBox ID="txtYemekMalzeme" runat="server" CssClass="form-input" TextMode="MultiLine" />
                    </div>

                    <div class="form-group">
                        <label>Yemek Tarif</label>
                        <asp:TextBox ID="txtYemekTarif" runat="server" CssClass="form-input" TextMode="MultiLine" />
                    </div>

                    <div class="form-group">
                        <label>Yemek Resmi</label>
                        <asp:FileUpload ID="FileUpload1" runat="server" />
                    </div>

                    <asp:Button ID="btnYemekEkle"
                        runat="server"
                        Text="Yemek Ekle"
                        CssClass="btn-primary" OnClick="btnYemekEkle_Click" />

            </asp:Panel>
        </div>

    </div>
</asp:Content>
