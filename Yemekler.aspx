<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="Yemekler.aspx.cs" Inherits="Yemek.Yemekler" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        body {
        background-color: #f4f6f8;
font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
}

.home-container {
    max-width: 1100px;
    margin: 40px auto;
    padding: 0 15px;
}

.home-title {
    text-align: center;
    font-size: 34px;
    margin-bottom: 40px;
    letter-spacing: 2px;
}

.recipe-list {
    width: 100%;
}

/* Kart */
.recipe-card {
    background: #ffffff;
    border-radius: 18px;
    padding: 30px;
    margin-bottom: 30px;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.08);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.recipe-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 20px 45px rgba(0, 0, 0, 0.12);
}

/* Başlık */
.recipe-title {
    margin-bottom: 20px;
    font-size: 26px;
}

.recipe-link {
    color: #3498db;
    text-decoration: none;
}

.recipe-link:hover {
    text-decoration: underline;
}

/* İçerik */
.recipe-section {
    margin-bottom: 18px;
}

.section-label {
    display: block;
    font-weight: 600;
    margin-bottom: 6px;
    color: #34495e;
}

.section-content {
    line-height: 1.7;
    color: #555;
}

/* Alt Bilgiler */
.recipe-meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 25px;
    padding-top: 15px;
    border-top: 1px solid #e5e9f0;
    font-size: 14px;
}

.recipe-score {
    font-weight: 600;
    color: #f39c12;
}

    </style>
        <h1 class="home-title"><asp:Label ID="lblKategori" runat="server" Text="YEMEKLER" /></h1>
    <div class="home-container">


        <asp:DataList ID="DataList2" runat="server" CssClass="recipe-list" RepeatColumns="1">
            <ItemTemplate>

                <div class="recipe-card">

                    <h2 class="recipe-title">
                        <a class="recipe-link"
                           href="YemekDetay.aspx?YemekId=<%# Eval("YemekId") %>">
                            <%# Eval("YemekAd") %>
                        </a>
                    </h2>

                    
                    <img src="Uploads/<%# Eval("YemekResmi") %>" style="width:650px; height:450px;" />
                    <br />
                    <br />
                    <%--<asp:Image ID="Image1" ImageUrl=" <%# Eval("YemekResmi") %>" Width="650px" Height="450px" runat="server" />--%>

                    <div class="recipe-section">
                        <span class="section-label">Malzemeler</span>
                        <div class="section-content">
                            <%# Eval("YemekMalzeme") %>
                        </div>
                    </div>

                    <div class="recipe-section">
                        <span class="section-label">Yemek Tarifi</span>
                        <div class="section-content">
                            <%# Eval("YemekTarif") %>
                        </div>
                    </div>

                    <div class="recipe-meta">
                        <span>
                            <strong>Ekleme Tarihi:</strong>
                            <%# Eval("YemekTarih") %>
                        </span>
                        <span class="recipe-score">
                            ⭐ <%# Eval("YemekPuan") %>
                        </span>
                    </div>

                </div>

            </ItemTemplate>
        </asp:DataList>

    </div>

</asp:Content>
