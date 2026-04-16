<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login_.aspx.cs" Inherits="Yemek.Login" %>

<!DOCTYPE html>

<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Giriş - Yönetim</title>
    <style>
        body { font-family: Arial, Helvetica, sans-serif; background-color: #f4f4f4; }
        .login-card {
            width: 360px;
            margin: 70px auto;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            overflow: hidden;
            border: 1px solid #e6e6e6;
        }
        .login-header {
            background-color: #e74c3c; /* proje rengi */
            color: #fff;
            padding: 18px 20px;
            text-align: center;
            font-size: 18px;
            font-weight: 600;
        }
        .login-body { padding: 20px; }
        .login-body-button { text-align: center; }
        .login-body label { display:block; margin-bottom:6px; color:#333; font-weight:600; }
        .login-body input[type=text], .login-body input[type=password], .login-body .asp-textbox {
            width:280px; padding:10px 12px; margin-bottom:12px; border:1px solid #ddd; border-radius:4px;
        }
        .btn-login {
            display:inline-block; background-color:#2c3e50; color:#fff; padding:10px 16px; border-radius:4px; border:none; cursor:pointer; font-weight:600;
        }
        .btn-login:hover { background-color:#1f2b36; }
        .msg { color:#e74c3c; margin-bottom:8px; display:block; }
        .help { font-size:12px; color:#777; margin-top:10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <div class="login-header">Yönetim Girişi</div>
            <div class="login-body">
                <asp:Label ID="lblMessage" runat="server" CssClass="msg"></asp:Label>
                <asp:Label ID="Label1" runat="server" Text="E-posta:" AssociatedControlID="txtUser"></asp:Label>
                <asp:TextBox ID="txtUser" runat="server" placeholder="ornek@ornek.com"></asp:TextBox>

                <asp:Label ID="Label2" runat="server" Text="Şifre:" AssociatedControlID="txtPass"></asp:Label>
                <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="........"></asp:TextBox>

                <div class="login-body-button"><asp:Button ID="btnLogin" runat="server" Text="Giriş Yap" CssClass="btn-login" OnClick="btnLogin_Click" /></div>

                <div class="help"></div>
            </div>
        </div>
    </form>
</body>
</html>
