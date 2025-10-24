<%@ Page Title="Approve By PC" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Approval By PC.aspx.cs" Inherits="Claims.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Coordinator Approval</title>
    <style>
      
        :root {
            --primary-dark: #0f172a;
            --primary: #1e293b;
            --primary-light: #3b82f6;
            --accent: #38bdf8;
            --card-bg: #1e293b;
            --card-hover: #273549;
            --text-dark: #e0e7ff;
            --text-muted: #94a3b8;
            --radius: 12px;
            --shadow: 0 6px 18px rgba(0,0,0,0.5);
            --shadow-hover: 0 10px 25px rgba(0,0,0,0.7);
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--primary-dark);
            color: var(--text-dark);
            margin: 0;
            padding: 40px 20px;
        }

        h1 {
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

        .btn {
            padding: 8px 15px;
            border: none;
            border-radius: var(--radius);
            cursor: pointer;
            font-size: 0.9rem;
            font-weight: 600;
            color: #fff;
            transition: all 0.3s ease;
        }

       
        .approve-btn {
            background-color: #28a745;
        }

        .approve-btn:hover {
            background-color: #218838;

        
        .decline-btn {
              background-color: #dc3545;
            }

        .decline-btn:hover {
              background-color: #c82333;
            }

        .status {
            font-weight: bold;
        }

        a {
            color: var(--primary-light);
            text-decoration: none;
        }

        a:hover {
            color: var(--accent);
            text-decoration: underline;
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

    <h1>Approve or Decline Claims - Program Coordinator</h1>

    <table id="approvalTable">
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
            <tr>
                <td>CLM001</td>
                 <td>Kholeka</td>
                 <td>PROG6112</td>
                 <td>12</td>
                 <td>45.00</td>
                 <td>540.00</td>
                 <td><a href="#">claim_doc.pdf</a></td>
                <td>
                    <button class="btn approve-btn" onclick="approve(this)">Approve</button>
                    <button class="btn decline-btn" onclick="decline(this)">Decline</button>
                </td>
                <td class="status">Pending</td>
            </tr>
        </tbody>
    </table>

    <script>
        function approve(btn) {
            const row = btn.closest("tr");
            row.querySelector(".status").innerText = "Approved";
            row.querySelector(".status").style.color = "#28a745";
            disableActions(row);
        }

        function decline(btn) {
            const reason = prompt("Enter reason for declining:");
            if (!reason) return;
            const row = btn.closest("tr");
            row.querySelector(".status").innerText = "Declined: " + reason;
            row.querySelector(".status").style.color = "#dc3545";
            disableActions(row);
        }

        function disableActions(row) {
            const buttons = row.querySelectorAll("button");
            buttons.forEach(btn => btn.disabled = true);
        }
    </script>

</body>
</html>


</asp:Content>
