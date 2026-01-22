<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
ArrayList<ArrayList<String>> userList =
    (ArrayList<ArrayList<String>>) request.getAttribute("userList");

String keyword = request.getParameter("keyword");
if (keyword == null) keyword = "";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ユーザー検索</title>

<style>
body {
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN","Meiryo",sans-serif;
    background-color:#F4F7F6;
    color:#2C3E50;
}
h1{text-align:center;margin:30px 0;}
.card{
    background:#fff;
    padding:30px;
    margin:30px auto;
    max-width:900px;
    border-radius:12px;
    box-shadow:0 6px 14px rgba(0,0,0,0.15);
}
.row{
    display:grid;
    grid-template-columns:150px 1fr;
    gap:15px;
    margin-bottom:12px;
}
.label{font-weight:bold;text-align:right;}
.buttons{
    display:flex;
    justify-content:center;
    gap:20px;
    margin-top:25px;
}
.btn{
    padding:10px 30px;
    border-radius:30px;
    border:none;
    cursor:pointer;
}
.search{background:#3498DB;color:#fff;}
.back{background:#fff;border:2px solid #3498DB;}
.edit{background:#3498DB;color:#fff;}
.delete{background:#E74C3C;color:#fff;}
</style>

</head>
<body>

<jsp:include page="corporation_sidebar.jsp" />

<h1>ユーザー検索</h1>

<div class="card">
<form action="Corporation_user_search_Servlet" method="get">

    <div class="row">
        <div class="label">名前</div>
        <input type="text" name="keyword" value="<%= keyword %>">
    </div>

    <div class="buttons">
        <!-- 戻る -->
        <button
            type="button"
            class="btn back"
            onclick="location.href='<%= request.getContextPath() %>/Corporation_Start_Servlet'">
            戻る
        </button>

        <!-- 検索 -->
        <button type="submit" class="btn search">
            検索
        </button>
    </div>

</form>
</div>


<% if (userList != null && !userList.isEmpty()) { 
   for (ArrayList<String> user : userList) { %>

<div class="card">
    <h2 style="text-align:center;">ユーザー情報</h2>

    <div class="row"><div class="label">名前</div><div><%= user.get(1) %></div></div>
    <div class="row"><div class="label">メール</div><div><%= user.get(2) %></div></div>
    <div class="row"><div class="label">契約</div><div><%= user.get(3)!=null?user.get(3):"未登録" %></div></div>
    <div class="row"><div class="label">車種</div><div><%= user.get(4)!=null?user.get(4):"未登録" %></div></div>
    <div class="row"><div class="label">車両番号</div><div><%= user.get(5)!=null?user.get(5):"未登録" %></div></div>
    <div class="row"><div class="label">電話番号</div><div><%= user.get(6)!=null?user.get(6):"未登録" %></div></div>

    <div class="buttons">
        <form action="Corporation_user_serch_history_Servlet">
            <input type="hidden" name="id" value="<%= user.get(0) %>">
            <button class="btn back">予約履歴</button>
        </form>
    </div>
</div>

<% } } else if (userList != null) { %>
<p style="text-align:center;">該当するユーザーがいません</p>
<% } %>

</body>
</html>
