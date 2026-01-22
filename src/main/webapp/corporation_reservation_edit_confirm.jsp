<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
request.setCharacterEncoding("UTF-8");

/* 変更後(この画面で唯一変更される) */
String reservationDate = request.getParameter("reservationDate");
String reservationTime = request.getParameter("reservationTime");

/* 変更前から引き継ぐ情報 */
String userId = request.getParameter("userId");
String content = request.getParameter("content");
String contentText = request.getParameter("contentText");
String trolley = request.getParameter("trolley");
String id = request.getParameter("id");

/* null対策 */
if (content == null) content = "";
if (contentText == null) contentText = "";
if (trolley == null) trolley = "";
if (userId == null) userId = "";
%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約変更内容確認</title>
<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Segoe UI","Hiragino Kaku Gothic ProN","Meiryo",sans-serif;
}

body {
  min-height: 100vh;
  background-color: #F4F7F6;
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 20px;
  color: #2C3E50;
}

.confirm-container {
  width: 100%;
  max-width: 520px;
  background-color: #FFFFFF;
  padding: 32px;
  border-radius: 14px;
  box-shadow: 0 12px 24px rgba(0,0,0,0.15);
}

h1 {
  text-align: center;
  font-size: 24px;
  margin-bottom: 28px;
}

.confirm-section {
  background-color: #F4F7F6;
  padding: 18px;
  border-radius: 10px;
  margin-bottom: 28px;
  border-left: 5px solid #2C3E50;
}

.confirm-row {
  display: flex;
  gap: 14px;
  padding: 12px 0;
  border-bottom: 1px solid #E0E0E0;
}

.confirm-row:last-child {
  border-bottom: none;
}

.label {
  min-width: 110px;
  font-weight: bold;
}

.value {
  color: #333;
  line-height: 1.6;
  word-break: break-word;
}

button {
  width: 100%;
  padding: 14px;
  border-radius: 10px;
  font-size: 16px;
  font-weight: bold;
  border: none;
  cursor: pointer;
  transition: all 0.3s ease;
}

.btn-confirm {
  background-color: #3498DB;
  color: #FFFFFF;
  margin-top: 20px;
}

.btn-confirm:hover {
  background-color: #2f89c6;
  box-shadow: 0 8px 16px rgba(52,152,219,0.4);
  transform: translateY(-2px);
}

.btn-back {
  margin-top: 14px;
  background-color: #FFFFFF;
  color: #3498DB;
  border: 2px solid #3498DB;
  font-size: 14px;
}

.btn-back:hover {
  background-color: #EAF2FB;
}

@media screen and (max-width:480px){
  .confirm-container { padding: 24px; }
  .confirm-row { flex-direction: column; gap: 4px; }
  .label { min-width: auto; }
}
</style>
</head>
<body>

<div class="confirm-container">
  <h1>予約変更内容確認</h1>

  <div class="confirm-section">
    <div class="confirm-row">
      <div class="label">日付</div>
      <div class="value"><%= reservationDate %></div>
    </div>
    <div class="confirm-row">
      <div class="label">時間</div>
      <div class="value"><%= reservationTime %></div>
    </div>
    <div class="confirm-row">
      <div class="label">ユーザーID</div>
      <div class="value"><%= userId %></div>
    </div>
    <div class="confirm-row">
      <div class="label">作業内容</div>
      <div class="value"><%= content.isEmpty() ? "-" : content %></div>
    </div>
    <div class="confirm-row">
      <div class="label">その他</div>
      <div class="value"><%= contentText.isEmpty() ? "-" : contentText %></div>
    </div>
    <div class="confirm-row">
      <div class="label">台車</div>
      <div class="value"><%= trolley.isEmpty() ? "-" : trolley %></div>
    </div>
  </div>

  <form action="Corporation_Reservation_Edit_Servlet" method="get">
    <!-- 変更後 -->
    <input type="hidden" name="reservationDate" value="<%= reservationDate %>">
    <input type="hidden" name="reservationTime" value="<%= reservationTime %>">

    <!-- 変更不可(引き継ぎ) -->
    <input type="hidden" name="content" value="<%= content %>">
    <input type="hidden" name="contentText" value="<%= contentText %>">
    <input type="hidden" name="trolley" value="<%= trolley %>">
    <input type="hidden" name="id" value="<%= id %>">

    <button type="submit" class="btn-confirm">更新を確定</button>
    <button type="button" class="btn-back" onclick="history.back()">戻る</button>
  </form>
</div>

</body>
</html>