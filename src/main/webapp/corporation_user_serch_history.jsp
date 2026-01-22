<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
ArrayList<ArrayList<String>> historyList =
    (ArrayList<ArrayList<String>>) request.getAttribute("historyList");

String userName = (String) request.getAttribute("userName");
if (userName == null) userName = "";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>予約履歴</title>

<style>
body {
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN","Meiryo",sans-serif;
    background-color:#F4F7F6;
    color:#2C3E50;
}
h1 {
    text-align:center;
    margin:30px 0;
}
.card {
    background:#fff;
    padding:30px 40px;
    margin:30px auto;
    max-width:1000px;
    border-radius:12px;
    box-shadow:0 6px 14px rgba(0,0,0,0.15);
}
table {
    width:100%;
    border-collapse:collapse;
}
th {
    background:#2C3E50;
    color:#fff;
    padding:12px;
    text-align:center;
}
td {
    padding:10px;
    text-align:center;
    border-bottom:1px solid #E0E0E0;
}
tr:hover td {
    background:#F0F4F7;
}
.buttons {
    display:flex;
    justify-content:center;
    margin-top:30px;
}
.btn {
    padding:10px 36px;
    border-radius:30px;
    border:2px solid #3498DB;
    background:#fff;
    cursor:pointer;
}
.btn:hover {
    background:#EAF2FB;
}
</style>

</head>
<body>

<h1>予約履歴</h1>

<div class="card">
    <h2 style="text-align:center; margin-bottom:20px;">
        <%= userName %> さんの予約履歴
    </h2>

<% if (historyList != null && !historyList.isEmpty()) { %>

    <table>
        <tr>
            <th>予約日</th>
            <th>時間</th>
            <th>内容</th>
            <th>詳細</th>
            <th>台車</th>
        </tr>

        <% for (ArrayList<String> h : historyList) { %>
        <tr>
            <td><%= h.get(0) %></td>
            <td><%= h.get(1) %></td>
            <td><%= h.get(2) != null ? h.get(2) : "" %></td>
            <td><%= h.get(3) != null ? h.get(3) : "" %></td>
            <td><%= h.get(4) %></td>
        </tr>
        <% } %>
    </table>

<% } else { %>

    <p style="text-align:center;">予約履歴はありません</p>

<% } %>

    <div class="buttons">
        <button class="btn" onclick="history.back()">戻る</button>
    </div>
</div>

</body>
</html>
