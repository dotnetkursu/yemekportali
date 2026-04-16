<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="TarifOnerileri.aspx.cs" Inherits="Yemek.TarifOnerileri" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        body {
            background-color: #f4f6f8;
            font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
        }

        .gunun-yemegi-container {
            width: 720px;
            margin: 40px auto;
        }

        .gunun-yemegi-title {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
            letter-spacing: 1px;
        }

        .gunun-yemegi-list {
            display: block;
        }

        .yemek-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 25px 30px;
            margin-bottom: 25px;
            width: 600px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
            transition: transform 0.25s, box-shadow 0.25s;
        }

        .yemek-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.12);
        }

        .yemek-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
        }

        .yemek-adi {
            font-size: 22px;
            font-weight: 600;
            color: #34495e;
            border-radius: 20px;
        }

        .yemek-puan {
            background-color: #e67e22;
            color: #f4f6f8;
            padding: 6px 14px;
            margin-left: 10px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
        }

        .yemek-body h4 {
            margin-bottom: 8px;
            color: #e67e22;
            font-weight: 600;
        }

        .yemek-body p {
            line-height: 1.7;
            color: #555555;
            font-size: 15px;
        }

    </style>

    <h1 class="gunun-yemegi-title">TARİF ÖNERİLERİ</h1>
    <div class="gunun-yemegi-container">

    <asp:DataList ID="DataList2" runat="server" CssClass="gunun-yemegi-list">
        <ItemTemplate>
            <div class="yemek-card">
                <div class="yemek-header">
                    <asp:Label ID="Label2" runat="server"
                        CssClass="yemek-adi"
                        Text='<%# Eval("TarifAd") %>'>
                    </asp:Label>

                    <span class="yemek-puan">
                        <asp:Label ID="Label1" runat="server"
                            Text='<%# Eval("TarifSahip") %>'>
                        </asp:Label>
                    </span>
                </div>

                <div class="yemek-body">
    <h4>Malzeme</h4>
    <p>
        <asp:Label ID="Label4" runat="server"
            Text='<%# Eval("TarifMalzeme") %>'>
        </asp:Label>
    </p>
</div>

                <div class="yemek-body">
                    <h4>Tarif</h4>
                    <p>
                        <asp:Label ID="Label3" runat="server"
                            Text='<%# Eval("TarifYapilis") %>'>
                        </asp:Label>
                    </p>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</div>

</asp:Content>

