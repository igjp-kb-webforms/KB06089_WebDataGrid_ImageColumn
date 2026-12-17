<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="KB6089_SampleApp1.WebForm1" %>

<%@ Register Assembly="Infragistics4.Web.v19.1, Version=19.1.20191.253, Culture=neutral, PublicKeyToken=7dd5c3163f2cd0cb" Namespace="Infragistics.Web.UI.GridControls" TagPrefix="ig" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div>
            <ig:WebDataGrid ID="WebDataGrid1" runat="server" Height="500px" Width="400px" AutoGenerateColumns="False" DataKeyFields="ID" >
                <Columns>
                    <ig:BoundDataField DataFieldName="ID" Key="ID">
                        <Header Text="ID">
                        </Header>
                    </ig:BoundDataField>
                    <ig:TemplateDataField Key="TemplateField">
                        <ItemTemplate>
                            <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("ImageUrl")%>' />
                        </ItemTemplate>
                        <Header Text="TemplateField">
                        </Header>
                    </ig:TemplateDataField>
                </Columns>
            </ig:WebDataGrid>
        </div>
    </form>
</body>
</html>
