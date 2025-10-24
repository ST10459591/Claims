<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Homepage.aspx.cs" Inherits="Claims._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
   <!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dark Theme Dashboard</title>
<style>
    :root {
        --primary-dark: #0f172a;
        --primary: #1e293b;
        --primary-light: #3b82f6;
        --accent: #38bdf8;
        --card-bg: #1e293b;
        --card-hover: #273549;
        --text-light: #e0e7ff;
        --text-muted: #94a3b8;
        --radius: 12px;
        --shadow: 0 6px 18px rgba(0,0,0,0.5);
        --shadow-hover: 0 10px 25px rgba(0,0,0,0.7);
        --transition: all 0.3s ease;
    }

    body {
        font-family: 'Segoe UI', sans-serif;
        margin: 0;
        padding: 0;
        background-color: var(--primary-dark);
        color: var(--text-light);
    }

    header {
        padding: 20px 40px;
        background-color: var(--primary);
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: var(--shadow);
    }

    header h1 {
        margin: 0;
        font-size: 1.8rem;
    }

    nav a {
        margin-left: 20px;
        text-decoration: none;
        color: var(--text-light);
        font-weight: 500;
        transition: var(--transition);
    }

    nav a:hover {
        color: var(--accent);
        transform: translateY(-2px);
    }

    main {
        padding: 40px;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 30px;
    }

    .card {
        background-color: var(--card-bg);
        border-radius: var(--radius);
        padding: 25px;
        box-shadow: var(--shadow);
        transition: var(--transition);
        cursor: pointer;
    }

    .card:hover {
        background-color: var(--card-hover);
        transform: translateY(-5px);
        box-shadow: var(--shadow-hover);
    }

    .card h2 {
        margin-top: 0;
        color: var(--primary-light);
    }

    .card p {
        color: var(--text-muted);
        line-height: 1.5;
    }

    .btn {
        display: inline-block;
        padding: 10px 20px;
        margin-top: 15px;
        background-color: var(--primary-light);
        color: #fff;
        border: none;
        border-radius: var(--radius);
        text-decoration: none;
        font-weight: 600;
        transition: var(--transition);
    }

    .btn:hover {
        background-color: var(--accent);
        transform: translateY(-2px);
    }

    footer {
        text-align: center;
        padding: 20px;
        color: var(--text-muted);
        border-top: 1px solid #333;
    }

    @media(max-width: 600px) {
        main {
            padding: 20px;
            grid-template-columns: 1fr;
        }
        header {
            flex-direction: column;
            align-items: flex-start;
        }
        nav {
            margin-top: 10px;
        }
        nav a {
            margin-left: 0;
            margin-right: 15px;
        }
    }
</style>
</head>
<body>


<main>
    <div class="card">
        <h2>Add New Claim</h2>
        <p>Submit a new lecturer claim with all required documents.</p>
        <a href="#" class="btn">Add New Claim</a>
    </div>

    <div class="card">
        <h2>Track Claims</h2>
        <p>View and manage claims that are currently under review.</p>
        <a href="#" class="btn">Track Claims</a>
    </div>

    <div class="card">
        <h2>Approval By PC</h2>
        <p>Approve or decline claims as a Program Coordinator.</p>
        <a href="#" class="btn">Approval By PC</a>
    </div>

    <div class="card">
        <h2>Approval By PM</h2>
        <p>Approve or decline claims as a Program Manager.</p>
        <a href="#" class="btn">Approval By PM</a>
    </div>
</main>

</body>
</html>

</asp:Content>
