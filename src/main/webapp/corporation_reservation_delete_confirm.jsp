<%@ page contentType="text/html; charset=UTF-8" %>
<%
request.setCharacterEncoding("UTF-8");
String reservationId   = request.getParameter("reservation_id");
String userId          = request.getParameter("user_id");
String reservationDate = request.getParameter("reservation_date");
String reservationTime = request.getParameter("reservation_time");
String content         = request.getParameter("content");
%>


<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約削除確認</title>
<style>
body{ background:#F4F7F6; font-family:"Segoe UI","Meiryo",sans-serif;}
.container{ max-width:600px; margin:80px auto; background:#fff; padding:40px; border-radius:10px; box-shadow:0 10px 20px rgba(0,0,0,.15);}
h2{ background:#2C3E50; color:#fff; padding:12px; text-align:center; border-radius:6px;}
p{ font-size:16px; margin:20px 0;}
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

/* 削除（危険）ボタン */
.btn-confirm{
    background:#C0392B;   /* 赤 */
    color:#fff;
}

.btn-confirm:hover{
    background:#A93226;
}
.button-area{
    margin-top:30px;
    text-align:center;
}

.button-area form{
    display:inline-block;
    margin:0 10px;   /* ボタン間の余白 */
}

</style>
</head>
<body>
<div class="container">
<h2>予約削除確認</h2>
<p>
以下の予約を削除します。<br>
利用者ID：<b><%= userId %></b><br>
日付：<b><%= reservationDate %></b><br>
時間：<b><%= reservationTime %></b><br>
内容：<b><%= content %></b>
</p>

<div class="button-area">

    <!-- 削除ボタン -->
    <form action="<%= request.getContextPath() %>/Corporation_data_reservation_delete_confirm" method="get">
        <input type="hidden" name="reservation_id" value="<%= reservationId %>">
        <input type="hidden" name="confirm" value="yes">
        <button type="submit" class="btn btn-confirm">はい、削除する</button>
    </form>

    <!-- 戻るボタン -->
    <form action="<%= request.getContextPath() %>/Corporation_data_reservation_delete_Servlet" method="get">
    
        <button type="submit" class="btn btn-cancel">戻る</button>
    </form>

</div>



</div>
</body>
</html>
