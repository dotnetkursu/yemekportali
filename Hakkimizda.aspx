<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="Hakkimizda.aspx.cs" Inherits="Yemek.Hakkimizda" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
            body {
                background-color: #f4f6f8;
                font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
            }

            .about-container {
                max-width: 900px;
                margin: 60px auto;
                padding: 0 15px;
            }

            .about-card {
                background: #ffffff;
                border-radius: 16px;
                margin-bottom: 20px;
                padding: 40px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.08);
            }

            .about-title {
                text-align: center;
                margin-bottom: 30px;
                color: #2c3e50;
                letter-spacing: 1px;
            }

            .about-title::after {
                content: "";
                display: block;
                width: 80px;
                height: 4px;
                background: #3498db;
                margin: 15px auto 0;
                border-radius: 4px;
            }

            .about-text {
                font-size: 17px;
                line-height: 1.8;
                text-align: justify;
                color: #4a4a4a;
            }

    </style>
    <h1 class="about-title">HAKKIMIZDA</h1>
    <div class="about-container">
    <asp:DataList ID="DataList1" runat="server">
        <ItemTemplate>
            <div class="about-card">
                <h2><asp:Label ID="Label1" runat="server" Text='<%# Eval("Baslik") %>'></asp:Label></h2>
                <p class="about-text"><%# Eval("Icerik") %></p>
            </div>
        </ItemTemplate>
    </asp:DataList>
    </div>

</asp:Content>

