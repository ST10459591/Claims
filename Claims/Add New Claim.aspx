<%@ Page Title="Add New Claim" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Add New Claim.aspx.cs" Inherits="Claims.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add New Claim</title>
<style>
  :root {
      --primary: #1e293b;
      --primary-light: #3b82f6;
      --accent: #38bdf8;
      --bg: #0f172a;
      --card-bg: #1e293b;
      --card-hover: #273549;
      --text: #e0e7ff;
      --muted: #94a3b8;
      --shadow: 0 6px 18px rgba(0,0,0,0.5);
      --shadow-hover: 0 10px 25px rgba(0,0,0,0.7);
      --radius: 12px;
      --transition: all 0.3s ease;
  }

  body {
      font-family: 'Segoe UI', sans-serif;
      background-color: var(--bg);
      color: var(--text);
      padding: 40px 20px;
  }

  h1 {
      text-align: center;
      font-size: 2rem;
      margin-bottom: 40px;
      background: linear-gradient(90deg, var(--primary-light), var(--accent));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
  }

  form {
      max-width: 800px;
      margin: auto;
      background: var(--card-bg);
      padding: 40px;
      border-radius: var(--radius);
      box-shadow: var(--shadow);
      transition: var(--transition);
  }

  form:hover {
      background: var(--card-hover);
      box-shadow: var(--shadow-hover);
  }

  .form-group {
      margin-bottom: 20px;
  }

  label {
      display: block;
      font-weight: 600;
      margin-bottom: 8px;
  }

  input[type="text"], input[type="number"], input[type="file"] {
      width: 100%;
      padding: 12px;
      border-radius: 8px;
      border: 1px solid #475569;
      background-color: #273549;
      color: var(--text);
      font-size: 1rem;
      transition: var(--transition);
  }

  input:focus {
      border-color: var(--primary-light);
      box-shadow: 0 0 8px var(--accent);
      outline: none;
  }

  input[readonly] {
      background-color: #334155;
      color: var(--muted);
  }

  button {
      padding: 14px 30px;
      background: linear-gradient(90deg, var(--primary), var(--primary-light));
      color: #fff;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      font-weight: bold;
      transition: var(--transition);
  }

  button:hover {
      background: linear-gradient(90deg, var(--primary-light), var(--accent));
      transform: translateY(-2px);
      box-shadow: var(--shadow-hover);
  }

  table {
      width: 100%;
      margin-top: 40px;
      border-collapse: collapse;
      color: var(--text);
  }

  th, td {
      border: 1px solid #334155;
      padding: 12px;
      text-align: left;
  }

  th {
      background-color: #1e293b;
  }
</style>
</head>

<body>
<h1>Add New Claim</h1>

<form id="claimForm">
  <div class="form-group">
      <label for="claimID">Claim ID</label>
      <input type="text" id="claimID" required>
  </div>

  <div class="form-group">
      <label for="lecturerName">Lecturer Name</label>
      <input type="text" id="lecturerName" required>
  </div>

  <div class="form-group">
      <label for="moduleCode">Module Code</label>
      <input type="text" id="moduleCode" required>
  </div>

  <div class="form-group">
      <label for="hours">Hours</label>
      <input type="number" id="hours" required>
  </div>

  <div class="form-group">
      <label for="rate">Rate (per hour)</label>
      <input type="number" id="rate" required>
  </div>

  <div class="form-group">
      <label for="amount">Amount</label>
      <input type="number" id="amount" readonly>
  </div>

  <div class="form-group">
      <label for="document">Attach Document</label>
      <input type="file" id="document" required>
  </div>

  <button type="button" onclick="addClaim()">Submit</button>
</form>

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
      </tr>
  </thead>
  <tbody>

  </tbody>
</table>

<script>
    const hoursInput = document.getElementById('hours');
    const rateInput = document.getElementById('rate');
    const amountInput = document.getElementById('amount');

    function calculateAmount() {
        const hours = parseFloat(hoursInput.value) || 0;
        const rate = parseFloat(rateInput.value) || 0;
        amountInput.value = (hours * rate).toFixed(2);
    }
    hoursInput.addEventListener('input', calculateAmount);
    rateInput.addEventListener('input', calculateAmount);

    function addClaim() {
        const claimID = document.getElementById('claimID').value;
        const lecturerName = document.getElementById('lecturerName').value;
        const moduleCode = document.getElementById('moduleCode').value;
        const hours = document.getElementById('hours').value;
        const rate = document.getElementById('rate').value;
        const amount = document.getElementById('amount').value;
        const documentFile = document.getElementById('document').files[0];

        if (!claimID || !lecturerName || !moduleCode || !hours || !rate || !amount || !documentFile) {
            alert("Please complete all fields.");
            return;
        }

        const table = document.getElementById('claimsTable').getElementsByTagName('tbody')[0];
        const newRow = table.insertRow();

        newRow.insertCell(0).innerText = claimID;
        newRow.insertCell(1).innerText = lecturerName;
        newRow.insertCell(2).innerText = moduleCode;
        newRow.insertCell(3).innerText = hours;
        newRow.insertCell(4).innerText = parseFloat(rate).toFixed(2);
        newRow.insertCell(5).innerText = parseFloat(amount).toFixed(2);
        newRow.insertCell(6).innerText = documentFile.name;

        // Reset form
        document.getElementById('claimForm').reset();
        amountInput.value = '';
    }
</script>
</body>
</html>

    
</asp:Content>

