<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>

<%
ArrayList<ArrayList<String>> reserveList =
    (ArrayList<ArrayList<String>>) request.getAttribute("reserveList");
%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約一覧（削除）</title>
<style>
body{ background:#F4F7F6; font-family:"Segoe UI","Meiryo",sans-serif; }
.container{ max-width:900px; margin:60px auto; background:#fff; padding:40px; border-radius:10px; box-shadow:0 10px 20px rgba(0,0,0,.15);}
h2{ background:#2C3E50; color:#fff; padding:12px; text-align:center; border-radius:6px;}
table{ width:100%; border-collapse:collapse; margin-top:20px;}
th,td{ border:1px solid #ddd; padding:10px; text-align:center;}
th{ background:#2C3E50; color:#fff;}
.btn-delete{ padding:10px 24px; background:#C0392B; color:#fff; border:none; border-radius:6px; cursor:pointer;}
.btn-delete:hover{ background:#A93226; }
/* 戻るボタン用 */
.btn{
    padding:10px 24px;   /* 削除ボタンと同じサイズ */
    border:none;
    border-radius:6px;
    cursor:pointer;
    font-weight:bold;
}

.btn-cancel{
    background:#E0E0E0;  /* 濃いグレー（背景と調和） */
    color:#333;
}

.btn-cancel:hover{
    background:#CCCCCC;
}

/* 戻るボタン位置 */
.back-area{
    margin-top:30px;
    text-align:center;
}

</style>
</head>
<body>
<div class="container">
<h2>予約一覧（削除）</h2>

<table>
<tr>
    <th>利用者ID</th>
    <th>日付</th>
    <th>時間</th>
    <th>内容</th>
    <th>削除</th>
</tr>

<% if(reserveList != null && !reserveList.isEmpty()){
   for(ArrayList<String> r : reserveList){ %>
<tr>
    <td><%= r.get(1) %></td>
    <td><%= r.get(2) %></td>
    <td><%= r.get(3) %></td>
    <td><%= r.get(4) %></td>
    <td>
        <form action="<%= request.getContextPath() %>/corporation_reservation_delete_confirm.jsp" method="get">
    <input type="hidden" name="reservation_id" value="<%= r.get(0) %>">
    <input type="hidden" name="user_id" value="<%= r.get(1) %>">
    <input type="hidden" name="reservation_date" value="<%= r.get(2) %>">
    <input type="hidden" name="reservation_time" value="<%= r.get(3) %>">
    <input type="hidden" name="content" value="<%= r.get(4) %>">
    <button type="submit" class="btn-delete">削除</button>
         </form>
        
    </td>
</tr>
<% }} else { %>
<tr>
    <td colspan="5">予約はありません</td>
</tr>
<% } %>
</table>

<!-- 戻るボタン -->
<div class="back-area">
<form action="<%= request.getContextPath() %>/Corporation_Start_Servlet" method="get">
    <button type="submit" class="btn btn-cancel">戻る</button>
</form>
</div>

</div>
</body>
</html>
