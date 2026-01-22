<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
ArrayList<ArrayList<String>> userList =
    (ArrayList<ArrayList<String>>) request.getAttribute("userList");
%>

<% String error = (String)request.getAttribute("error"); %>

<% if(error != null){ %>
    <p style="color:red; font-weight:bold;"><%= error %></p>
<% } %>


<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>ユーザー削除</title>

<style>
body{
    background:#F4F7F6;
    font-family:"Segoe UI","Meiryo",sans-serif;
}
.container{
    max-width:700px;
    margin:60px auto;
    background:#fff;
    padding:40px;
    border-radius:10px;
    box-shadow:0 10px 20px rgba(0,0,0,.15);
}
h2{
    background:#2C3E50;
    color:#fff;
    padding:12px;
    text-align:center;
    border-radius:6px;
}
table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}
th,td{
    border:1px solid #ddd;
    padding:10px;
    text-align:center;
}
th{
    background:#2C3E50;
    color:#fff;
}
/* ===== 共通ボタン ===== */
.btn{
    padding:14px 30px;
    font-size:16px;
    font-weight:bold;
    border:none;
    border-radius:6px;
    cursor:pointer;
    transition:0.25s;
}

/* ===== 削除ボタン（赤） ===== */
.btn-delete{
    background:#C0392B;
    color:#fff;
}

.btn-delete:hover{
    background:#A93226;
    box-shadow:0 4px 8px rgba(0,0,0,.2);
}

/* ===== 戻るボタン ===== */
.btn-back{
    background:#2C3E50;
    color:#fff;
}

.btn-back:hover{
    background:#1F2E3A;
    box-shadow:0 4px 8px rgba(0,0,0,.2);
}

/* ===== 戻るボタン配置 ===== */
.back-area{
    margin-top:40px;
    text-align:center;
}



</style>
</head>

<body>
<div class="container">
<h2>ユーザー削除</h2>

<% if (error != null) { %>
<p style="color:red;"><%= error %></p>
<% } %>

<table border="1">
<tr>
    <th>名前</th>
    <th>削除</th>
</tr>

<% if (userList != null && !userList.isEmpty()) {
   for (ArrayList<String> u : userList) { %>

<tr>
    <td><%= u.get(1) %></td>
    <td>
        <form action="<%= request.getContextPath() %>/User_Data_Delete_Servlet"
              method="get"
              onsubmit="return confirm('本当に削除しますか？');">
            <input type="hidden" name="user_id" value="<%= u.get(0) %>">
            <button type="submit" class="btn btn-delete">削除</button>
        </form>
    </td>
</tr>


<% }} else { %>
<tr>
    <td colspan="3">ユーザーがいません</td>
</tr>
<% } %>

</table>

<div class="back-area">
    <form action="<%= request.getContextPath() %>/corporation_delete.jsp" method="get">
        <button type="submit" class="btn btn-back">戻る</button>
    </form>
</div>

   
</div>

</div>
</body>
</html>
