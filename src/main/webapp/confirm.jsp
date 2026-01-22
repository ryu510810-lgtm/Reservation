<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
request.setCharacterEncoding("UTF-8");

String strDate = request.getParameter("reservation-date");
String strTime = request.getParameter("reservation-time");
String[] contents = request.getParameterValues("content");
String contentText = request.getParameter("content_text");
String strTrolley = request.getParameter("trolley");

String contentDisplay = "";
if (contents != null) {
    contentDisplay = String.join("、", contents);
}

String finalContent = "";

if (contents != null) {
    finalContent = String.join("、", contents);
}

%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>予約内容確認</title>
<style>
  /* ===== リセット ===== */
  * { margin:0; padding:0; box-sizing:border-box; font-family:"Segoe UI","Hiragino Kaku Gothic ProN",sans-serif; }

  body {
    min-height:100vh;
    background-color:#F4F7F9;
    display:flex;
    justify-content:center;
    align-items:center;
  }

  .confirm-container {
    width:100%;
    max-width:500px;
    background-color:#FFF8F8;
    padding:35px;
    border-radius:15px;
    box-shadow:0 15px 30px rgba(0,0,0,0.2);
    animation:fadeIn 0.5s ease-in;
  }

  @keyframes fadeIn {
    from {opacity:0; transform:scale(0.95);}
    to {opacity:1; transform:scale(1);}
  }

  h1 {
    text-align:center;
    font-size:28px;
    margin-bottom:30px;
    color:#E60012;
    font-weight:bold;
    text-shadow:1px 1px 2px rgba(0,0,0,0.2);
  }

  /* ラベルと値を左右に整列 */
  .confirm-row {
    display:flex;
    justify-content:space-between;
    padding:8px 0;
    font-size:16px;
    color:#333;
    border-bottom:1px solid #EEE;
  }

  .confirm-row:last-child {
    border-bottom:none;
  }

  .label { font-weight:bold; color:#E60012; }
  .value { text-align:right; }

  .btn-confirm {
    width:100%;
    padding:15px;
    background-color:#E60012;
    color:#FFF;
    border:none;
    border-radius:10px;
    font-size:18px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
    margin-top:25px;
  }

  .btn-confirm:hover {
    opacity:0.9;
    box-shadow:0 10px 20px rgba(230,0,18,0.4);
    transform:translateY(-3px);
  }

 .btn-back {
  width: 100%;
  padding: 15px;
  background-color: #CCCCCC;
  color: #333;
  border: none;
  border-radius: 10px;
  font-size: 18px;
  font-weight: bold;
  cursor: pointer;
  transition: 0.3s;   /* ← 動きをなめらかに */
  margin-top: 10px;
}
 

.btn-back:hover {
  background-color: #BBBBBB;
  box-shadow: 0 8px 16px rgba(0,0,0,0.25); /* ← 影 */
  transform: translateY(-2px); 
}
 

  .btn-back:hover { background-color:#BBBBBB; }

  @media screen and (max-width:480px){
    .confirm-container{padding:25px;}
    .btn-back{width:100%; margin-top:10px;}
    .confirm-row{flex-direction:column; align-items:flex-start;}
    .value{text-align:left; margin-top:4px;}
  }
</style>
</head>
<body>

<div class="confirm-container">
<h1>予約内容確認</h1>

<div class="confirm-row">
  <div class="label">日付</div>
  <div class="value"><%= strDate %></div>
</div>
<div class="confirm-row">
  <div class="label">時間</div>
  <div class="value"><%= strTime %></div>
</div>
<div class="confirm-row">
  <div class="label">作業内容</div>
  <div class="value"><%= finalContent %></div>
</div>

<div class="confirm-row">
  <div class="label">その他</div>
  <div class="value"><%= contentText %></div>
</div>
<div class="confirm-row">
  <div class="label">台車</div>
  <div class="value"><%= strTrolley %></div>
</div>

<form action="Reservation_Servlet" method="get">
 <input type="hidden" name="reservation-date" value="<%= strDate %>">
    <input type="hidden" name="reservation-time" value="<%= strTime %>">
    <% if (contents != null) {
       for (String c : contents) { %>
        <input type="hidden" name="content" value="<%= c %>">
    <% }} %>
    <input type="hidden" name="content_text" value="<%= contentText %>">
    <input type="hidden" name="trolley" value="<%= strTrolley %>">
    <!-- ボタンは最後 -->
    <button type="submit" name="btn" value="ok" class="btn-confirm">予約確定</button>
    <button type="submit" name="btn" value="back" class="btn-back">戻る</button>
</form>



</div>

</body>
</html>
