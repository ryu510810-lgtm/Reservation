<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.LocalDate" %>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約履歴</title>

<style>
body {
    background-color: #F4F7F9;
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN",sans-serif;
}

.container {
    max-width: 900px;
    margin: 40px auto;
    background: #FFFFFF;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
}

h2 {
    text-align: center;
    margin-bottom: 24px;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background-color: #E60012;
    color: #FFFFFF;
    padding: 10px;
}

td {
    padding: 10px;
    border-bottom: 1px solid #CCCCCC;
    text-align: center;
}

table form {
    margin: 0;
}

button {
    padding: 6px 14px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-size: 13px;
}

.btn-edit {
    background-color: #1976d2;
    color: #fff;
}

.btn-delete {
    background-color: #d32f2f;
    color: #fff;
}

.back-btn {
    margin-top: 30px;
    text-align: center;
}

.back-btn a {
    display: inline-block;
    padding: 12px 40px;
    border-radius: 30px;
    background-color: #E60012;
    color: #FFFFFF;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.back-btn a :hover{
    opacity:0.85;
}

</style>
</head>

<body>

<jsp:include page="sidebar.jsp" />

<div class="container">
<h2>予約履歴</h2>

<table>
<tr>
    <th>日付</th>
    <th>時間</th>
    <th>作業内容</th>
    <th>詳細</th>
    <th>台車</th>
    <th>変更・削除</th>
</tr>

<%
ArrayList<ArrayList<String>> list =
    (ArrayList<ArrayList<String>>) request.getAttribute("list");

if (list != null && list.size() > 0) {
    for (ArrayList<String> rec : list) {
%>
<tr>
    <td><%= rec.get(0) %></td>
    <td><%= rec.get(1) %></td>
    <td><%= rec.get(2) %></td>
    <td>
    <%
        if (rec.get(3) != null && !rec.get(3).isEmpty()) {
    %>
        <%= rec.get(3) %>
    <%
        } else {
    %>
        －
    <%
        }
    %>
</td>
    
    <td><%= rec.get(4) %></td>

   <%
    LocalDate today = LocalDate.now();
    LocalDate date = LocalDate.parse(rec.get(0));

    // 予約日の2日前まで変更・削除可（前日・当日は不可）
    boolean canEdit = today.plusDays(1).isBefore(date);
%>
   

    <td>
    <% if (canEdit) { %>
    <a href="Reservation_Edit_Servlet?mode=edit&id=<%= rec.get(5) %>">変更</a>
    |
    <a href="Reservation_Edit_Servlet?mode=delete&id=<%= rec.get(5) %>"
       onclick="return confirm('この予約を削除しますか？');">削除</a>
    <% } else { %>
        変更不可
    <% } %>
    </td>
    
    
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="6">予約履歴はありません</td>
</tr>
<%
}
%>

</table>

<div class="back-btn">
    <a href="top.jsp">戻る</a>
</div>

</div>

</body>
</html>
