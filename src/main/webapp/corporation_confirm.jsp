<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
request.setCharacterEncoding("UTF-8");

String strDate = request.getParameter("reservation-date");
String strTime = request.getParameter("reservation-time");
String strName = request.getParameter("name");
String strContent = request.getParameter("content");
String contentText = request.getParameter("content_text");
String strTrolley = request.getParameter("trolley");
%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>予約内容確認</title>
<style>
 /* ===== リセット ===== */
* {
  margin:0;
  padding:0;
  box-sizing:border-box;
  font-family:"Segoe UI","Hiragino Kaku Gothic ProN","Meiryo",sans-serif;
}

body {
  min-height:100vh;
  background-color:#F4F7F6;
  display:flex;
  justify-content:center;
  align-items:center;
  color:#2C3E50;
}

.confirm-container {
  width:100%;
  max-width:500px;
  background-color:#FFFFFF;
  padding:32px;
  border-radius:14px;
  box-shadow:0 12px 24px rgba(0,0,0,0.15);
}

h1 {
  text-align:center;
  font-size:26px;
  margin-bottom:26px;
  color:#2C3E50;
  font-weight:bold;
}

/* 行 */
.confirm-row {
  display:flex;
  justify-content:space-between;
  padding:10px 0;
  font-size:15px;
  border-bottom:1px solid #E0E0E0;
}

.confirm-row:last-child {
  border-bottom:none;
}

.label {
  font-weight:bold;
  color:#2C3E50;
}

.value {
  text-align:right;
  color:#333;
}

/* 確定ボタン */
.btn-confirm {
  width:100%;
  padding:14px;
  background-color:#3498DB;
  color:#FFFFFF;
  border:none;
  border-radius:10px;
  font-size:17px;
  font-weight:bold;
  cursor:pointer;
  transition:0.3s;
  margin-top:24px;
}

.btn-confirm:hover {
  background-color:#2f89c6;
  box-shadow:0 8px 16px rgba(52,152,219,0.4);
  transform:translateY(-2px);
}

/* ===== 戻るボタン（予約フォームと統一） ===== */
.btn-back {
  width: 40%;
  padding: 10px 36px;
  background-color: #FFFFFF;
  color: #3498DB;
  border: 2px solid #3498DB;
  border-radius: 30px;
  font-size: 14px;
  font-weight: bold;
  cursor: pointer;
  margin-top: 16px;
  transition: background-color 0.3s ease;
}

.btn-back:hover {
  background-color: #EAF2FB;
}



@media screen and (max-width:480px){
  .confirm-container{padding:24px;}
  .btn-back{width:100%;}
  .confirm-row{flex-direction:column; align-items:flex-start;}
  .value{text-align:left; margin-top:4px;}
}
 </style>
 
 <script type="text/javascript">
 function validateForm() {
	    const name = document.getElementsByName("name")[0].value;

	    if (!name) {
	        alert("名前を入力してください。");
	        return false;
	    }
	    return true;
	}

 </script>
 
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
  <div class="label">名前</div>
  <div class="value"><%= strName %></div>
</div>
<div class="confirm-row">
  <div class="label">作業内容</div>
  <div class="value"><%= strContent %></div>
</div>
<div class="confirm-row">
  <div class="label">その他</div>
  <div class="value"><%= contentText %></div>
</div>
<div class="confirm-row">
  <div class="label">台車</div>
  <div class="value"><%= strTrolley %></div>
</div>

<form action="Corporation_Reservation_Servlet" method="get">
    <input type="hidden" name="reservation-date" value="<%= strDate %>">
    <input type="hidden" name="reservation-time" value="<%= strTime %>">
    <input type="hidden" name="name" value="<%= strName %>">
    <input type="hidden" name="content" value="<%= strContent %>">
    <input type="hidden" name="content_text" value="<%= contentText %>">
    <input type="hidden" name="trolley" value="<%= strTrolley %>">
    <button type="submit" name="btn" value="ok" class="btn-confirm">予約確定</button>
    <button type="submit" name="btn" value="back" class="btn-back">戻る</button>
</form>



</div>

</body>
</html>
