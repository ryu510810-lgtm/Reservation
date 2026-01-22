<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
List<String> dateList = (List<String>)request.getAttribute("dateList");
Set<String> reservedSet = (Set<String>)request.getAttribute("reservedSet");
Map<String,String> reservationInfoMap =
    (Map<String,String>)request.getAttribute("reservationInfoMap");

String startDate = (String)request.getAttribute("startDate");
String prevDate  = (String)request.getAttribute("prevDate");
String nextDate  = (String)request.getAttribute("nextDate");

String[] times = {
    "10:00","11:00","12:00","13:00",
    "14:00","15:00","16:00","17:00","18:00"
};
%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約状況（履歴表示）</title>

<style>
/* ==================================================
   リセット・基本設定
================================================== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN","Meiryo",sans-serif;
}

body {
    min-height: 100vh;
    background-color: #F4F7F6;
    padding: 40px;
    color: #2C3E50;
}

/* ==================================================
   見出し
================================================== */
h2 {
    display: inline-block;
    margin-bottom: 24px;
    padding: 12px 24px;
    background-color: #2C3E50;
    color: #FFFFFF;
    border-radius: 6px;
    box-shadow: 0 6px 14px rgba(0,0,0,0.2);
}

/* ==================================================
   ナビゲーション
================================================== */
.nav-area {
    display: flex;
    justify-content: space-between;
    align-items: cente;
}

.week-btn {
    padding: 12px 26px;
    border-radius: 8px;
    background-color: #2C3E50;
    color: #FFFFFF;
    text-decoration: none;
    font-size: 15px;
    font-weight: bold;
    box-shadow: 0 6px 14px rgba(0,0,0,0.2);
    transition: all 0.25s ease;
}

.week-btn:hover {
    background-color: #1F2F3F;
    transform: translateY(-2px);
}

/* ==================================================
   共通ボタン
================================================== */
.btn-outline-blue {
    background-color: #FFFFFF;
    color: #3498DB;
    border: 2px solid #3498DB;
    padding: 14px 30px;
    border-radius: 30px;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

.btn-outline-blue:hover {
    background-color: #EAF2FB;
}

/* ==================================================
   テーブル
================================================== */
.table-wrapper {
    overflow-x: auto;
}

table {
    border-collapse: collapse;
    background-color: #FFFFFF;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 10px 20px rgba(0,0,0,0.15);
}

th, td {
    border: 1px solid #E0E0E0;
    padding: 12px 16px;
    text-align: center;
    font-size: 14px;
    min-width: 107px;
}

th {
    background-color: #2C3E50;
    color: #FFFFFF;
}

/* ==================================================
   セル状態
================================================== */
.reserved,
.available {
    width: 40px;
    height: 40px;
    line-height: 40px;
    margin: auto;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

/* 予約あり */
.reserved {
    background: #FDECEC;
    color: #C0392B;
    box-shadow: 0 4px 10px rgba(192,57,43,0.25);
}

.reserved:hover {
    background: #F8CACA;
    transform: scale(1.1);
}

/* 空き */
.available {
    background: #E6F6EA;
    color: #1A7F37;
}

.available:hover {
    background: #CDEED7;
    transform: scale(1.1);
}

/* 火曜・過去 */
.tuesday,
.past-time {
    background-color: #D3D3D3;
    color: #888;
    cursor: not-allowed;
}

.tuesday:hover,
.past-time:hover {
    transform: none;
}

/* 今日 */
.today-header {
    background-color: #FFF3CD;
    color: #856404;
    font-weight: bold;
    box-shadow: inset 0 -4px 0 #F0AD4E;
}

/* ==================================================
   モーダル
================================================== */
.modal-bg {
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.55);
    display: none;
    justify-content: center;
    align-items: center;
    z-index: 999;
}

.modal {
    background: #fff;
    width: 420px;
    border-radius: 12px;
    padding: 28px;
    box-shadow: 0 14px 36px rgba(0,0,0,0.35);
}

.modal h3 {
    background: #2C3E50;
    color: #fff;
    padding: 14px;
    margin: -28px -28px 20px;
    border-radius: 12px 12px 0 0;
}

.modal-info-box {
    background: #F4F7F6;
    padding: 16px;
    border-left: 5px solid #2C3E50;
}

.modal-btn-area {
    display: flex;
    justify-content: space-between;
    margin-top: 24px;
}

/* 削除 */
.btn-delete {
    background-color: #C0392B;
    color: #FFFFFF;
    border: 2px solid #C0392B;
    padding: 14px 30px;
    border-radius: 30px;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
}

.btn-delete:hover {
    background-color: #A93226;
}

/* ==================================================
   レスポンシブ
================================================== */
@media screen and (max-width: 768px) {
    body {
        padding: 20px;
    }

    th, td {
        padding: 8px 10px;
        font-size: 12px;
    }

    .nav-area {
        flex-direction: column;
    }

    .week-btn,
    .btn-outline-blue {
        width: 100%;
        text-align: center;
    }

    .modal-btn-area {
        flex-direction: column;
        gap: 14px;
    }

    .modal-btn-area button {
        width: 100%;
    }
}
/* ==================================================
   カレンダー＋表示ボタン（履歴用）
================================================== */
.date-form {
    display: flex;
    align-items: center;
    gap: 16px;
    padding: 16px 20px;
    background: #FFFFFF;
    border-radius: 10px;
    box-shadow: 0 8px 18px rgba(0,0,0,0.15);
    width: fit-content;
}

.date-label {
    display: flex;
    flex-direction: column;
    font-size: 13px;
    font-weight: bold;
    color: #2C3E50;
}

.date-input {
    margin-top: 6px;
    padding: 10px 14px;
    border-radius: 6px;
    border: 2px solid #D6EAF8;
    font-size: 14px;
    cursor: pointer;
}

.date-input:focus {
    outline: none;
    border-color: #3498DB;
    box-shadow: 0 0 0 3px rgba(52,152,219,0.25);
}

/* 表示ボタン（予約するボタンと同配色） */
.date-submit {
    background-color: #3498DB;
    color: #FFFFFF;
    border: none;
    padding: 10px 22px;
    border-radius: 8px;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
    box-shadow: 0 6px 14px rgba(52,152,219,0.35);
    transition: background-color 0.3s ease, box-shadow 0.3s ease, transform 0.3s ease;
    margin-top: 27px;
}

.date-submit:hover {
    background-color: #2f89c6;
    box-shadow: 0 8px 16px rgba(52,152,219,0.35);
    transform: translateY(-2px);
}
/* 戻るボタン（予約フォームと同配色） */
.back-btn {
    background-color: #FFFFFF;
    color: #3498DB;
    border: 2px solid #3498DB;
    padding: 14px 36px;
    border-radius: 30px;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
    transition: background-color 0.3s ease, color 0.3s ease;
}

.back-btn:hover {
    background-color: #EAF2FB;
}



</style>

<script>
function showInfo(info) {
    alert(info);
}
</script>
</head>

<body>

<h2>予約履歴</h2>

<!-- カレンダー -->
<form method="get"
      action="Corporation_history_Servlet"
      class="date-form">

    <label class="date-label">
        表示開始日
        <input type="date"
               name="startDate"
               value="<%= startDate %>"
               class="date-input">
    </label>

    <button type="submit" class="date-submit">
        表示
    </button>
   
    

</form>



<br>

<div class="nav-area">

    <!-- 左側：週移動 -->
    <div>
        <a href="?startDate=<%= prevDate %>">◀ 前の週</a>
        ｜
        <a href="?startDate=<%= nextDate %>">次の週	▶</a>
    </div>

    <!-- 右側：戻る -->
    <button type="button"
        class="back-btn"
        onclick="location.href='<%= request.getContextPath() %>/Corporation_Start_Servlet'">
        戻る
    </button>
   

</div>

<br><br>

<table>
<tr>
    <th>時間＼日付</th>
<%
java.text.SimpleDateFormat sdf =
    new java.text.SimpleDateFormat("yyyy-MM-dd");
java.text.SimpleDateFormat disp =
    new java.text.SimpleDateFormat("M/d(E)", Locale.JAPAN);
java.text.SimpleDateFormat dayFmt =
    new java.text.SimpleDateFormat("u"); // 1=月,2=火...

for (String d : dateList) {
%>
    <th><%= disp.format(sdf.parse(d)) %></th>
<% } %>
</tr>

<% for (String time : times) { %>
<tr>
    <th><%= time %></th>

    <% for (String date : dateList) {

        String key = date + "_" + time;
        boolean reserved = reservedSet.contains(key);
        String info = reservationInfoMap.get(key);

        int dayOfWeek = Integer.parseInt(dayFmt.format(sdf.parse(date)));
        boolean isTuesday = (dayOfWeek == 2);

        String cls;
        if (isTuesday) {
            cls = "tuesday";
        } else {
            cls = reserved ? "reserved" : "available";
        }
    %>

    <td class="<%= cls %>"
        <% if (reserved && !isTuesday) { %>
            onclick="showInfo('<%= info.replace("\n","\\n") %>')"
        <% } %>>
        <%= isTuesday ? "-" : (reserved ? "×" : "〇") %>
    </td>

    <% } %>
</tr>
<% } %>

</table>

</body>
</html>
