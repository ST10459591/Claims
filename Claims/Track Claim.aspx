<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Track Claim.aspx.cs" Inherits="Claims.Track_Claim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<asp:GridView ID="gvClaims" 
              AutoGenerateColumns="False" 
              OnRowCommand="ApproveDecline_Command"
              CssClass="table table-striped">
    <Columns>
        <asp:BoundField DataField="ClaimID" HeaderText="Claim ID" />
        <asp:BoundField DataField="LecturerName" HeaderText="LecturerName" />
        <asp:BoundField DataField="Hours" HeaderText="Hours" />
        <asp:BoundField DataField="Rate" HeaderText="Rate" />
        <asp:BoundField DataField="Amount" HeaderText="Amount" />
        <asp:BoundField DataField="Status" HeaderText="Status" />
        <asp:ButtonField Text="Approve" CommandName="Approve" ButtonType="Button" />
        <asp:ButtonField Text="Decline" CommandName="Decline" ButtonType="Button" />
    </Columns>
</asp:GridView>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Track Claim</title>
    <style>
         :root {
            --primary-dark: #0f172a;
            --primary: #1e293b;
            --primary-light: #3b82f6;
            --secondary: #2563eb;
            --accent: #38bdf8;
            --card-bg: #1e293b;
            --card-hover: #273549;
            --text-dark: #e0e7ff;
            --text-muted: #94a3b8;
            --radius: 12px;
            --shadow: 0 6px 18px rgba(0,0,0,0.5);
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--primary-dark);
            color: var(--text-dark);
            margin: 0;
            padding: 40px 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 2rem;
            background: linear-gradient(90deg, var(--primary-light), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: var(--radius);
            overflow: hidden;
            box-shadow: var(--shadow);
            background-color: var(--card-bg);
        }

        th, td {
            padding: 15px;
            text-align: center;
            font-size: 0.95rem;
            color: var(--text-dark);
        }

        th {
            background-color: var(--primary);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        td {
            border-bottom: 1px solid #475569;
        }

        tr:nth-child(even) {
            background-color: var(--primary);
        }

        tr:nth-child(odd) {
            background-color: var(--card-hover);
        }

        tr:hover {
            background-color: #3b4266;
        }

        @media (max-width: 768px) {
            body {
                padding: 20px 10px;
            }

            th, td {
                padding: 10px;
                font-size: 0.85rem;
            }
        }
    </style>
</head>
<body>

    <h2>Track Lecturer Claim</h2>

    <table id="claimsTable">
        <thead>
            <tr>
                <th>Claim ID</th>
                <th>Lecturer Name</th>
                <th>Module Code</th>
                <th>Hours</th>
                <th>Rate</th>
                <th>Amount</th>
                <th>Document</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
      
        </tbody>
    </table>

</body>
</html>



</asp:Content>
