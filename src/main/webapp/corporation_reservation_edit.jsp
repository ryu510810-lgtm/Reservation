<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
/* ===== Servlet からの受取 ===== */
Integer id = (Integer) request.getAttribute("id");
String reservationDate = (String) request.getAttribute("reservationDate");
String reservationTime = (String) request.getAttribute("reservationTime");
String userId = (String) request.getAttribute("userId");
String content = (String) request.getAttribute("content");
String contentText = (String) request.getAttribute("contentText");
String trolley = (String) request.getAttribute("trolley");

Map<String, List<String>> reservedMap =
    (Map<String, List<String>>) request.getAttribute("reservedMap");


/* ===== 選択中の日付の予約済み時間 ===== */
List<String> reservedTimeList =
    reservedMap.getOrDefault(reservationDate, new ArrayList<>());

String[] times = {
    "10:00","11:00","12:00","13:00",
    "14:00","15:00","16:00","17:00","18:00"
};
%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約時間変更</title>

<style>
body {
    background:#F4F7F6;
    font-family:"Segoe UI","Hiragino Kaku Gothic ProN","Meiryo",sans-serif;
}
.container {
    max-width:520px;
    margin:40px auto;
    background:#FFF;
    padding:30px;
    border-radius:12px;
    box-shadow:0 8px 18px rgba(0,0,0,0.12);
}
h2 {
    text-align:center;
    margin-bottom:24px;
}
.info {
    background:#F4F7F6;
    padding:16px;
    border-radius:10px;
    margin-bottom:24px;
}
.row {
    display:flex;
    margin-bottom:10px;
}
.label {
    width:110px;
    font-weight:bold;
}
select,input[type="date"] {
    width:100%;
    padding:10px;
    border-radius:6px;
    border:1px solid #CCC;
}
button {
    width:100%;
    padding:12px;
    margin-top:16px;
    font-size:16px;
    border:none;
    border-radius:8px;
    cursor:pointer;
}
.submit {
    background:#3498DB;
    color:#FFF;
}
.submit:hover {
    background:#2f89c6;
}
.back {
    background:#FFF;
    border:2px solid #3498DB;
    color:#3498DB;
}
.back:hover {
    background:#EAF2FB;
}
</style>
</head>

<body>

<div class="container">
<h2>予約時間変更</h2>

<!-- 現在の予約情報 -->
<div class="info">
    <div class="row"><div class="label">日付</div><div><%= reservationDate %></div></div>
    <div class="row"><div class="label">時間</div><div><%= reservationTime %></div></div>
    <div class="row"><div class="label">名前</div><div><%= userId %></div></div>
    <div class="row"><div class="label">作業内容</div><div><%= content %></div></div>
    <div class="row"><div class="label">その他</div><div><%= contentText %></div></div>
    <div class="row"><div class="label">台車</div><div><%= trolley %></div></div>
</div>

<!-- 変更フォーム -->
<form action="corporation_reservation_edit_confirm.jsp" method="get">
    <input type="hidden" name="id" value="<%= id %>">
    <input type="hidden" name="userId" value="<%= userId %>">
    <input type="hidden" name="content" value="<%= content %>">
    <input type="hidden" name="contentText" value="<%= contentText %>">
    <input type="hidden" name="trolley" value="<%= trolley %>">

    <div>
        変更後の日付
        <input type="date" name="reservationDate" value="<%= reservationDate %>">
    </div>

    <div style="margin-top:14px;">
        変更後の時間
        <select name="reservationTime">
            <option value="">選択してください</option>
            <%
            for (String time : times) {
                if (reservedTimeList.contains(time) && !time.equals(reservationTime)) continue;
            %>
            <option value="<%= time %>" <%= time.equals(reservationTime) ? "selected" : "" %>>
                <%= time %>
            </option>
            <%
            }
            %>
        </select>
    </div>

    <button type="submit" class="submit">確認画面へ</button>
    <button type="button" class="back" onclick="history.back()">戻る</button>
</form>

</div>

</body>
</html>