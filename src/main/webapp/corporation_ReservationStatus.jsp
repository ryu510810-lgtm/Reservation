<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>

<%
List<String> dateList =
    (List<String>) request.getAttribute("dateList");
Set<String> reservedSet =
    (Set<String>) request.getAttribute("reservedSet");
Map<String, String> reservationInfoMap =
    (Map<String, String>) request.getAttribute("reservationInfoMap");
Map<String, Object> reservationIdMap =
    (Map<String, Object>) request.getAttribute("reservationIdMap");
Integer weekOffset =
    (Integer) request.getAttribute("weekOffset");

if (dateList == null) dateList = new ArrayList<>();
if (reservedSet == null) reservedSet = new HashSet<>();
if (reservationInfoMap == null) reservationInfoMap = new HashMap<>();
if (reservationIdMap == null) reservationIdMap = new HashMap<>();
if (weekOffset == null) weekOffset = 0;

String[] times = {
	    "10:00","11:00","12:00",
	    "13:00","14:00","15:00",
	    "16:00","17:00","18:00"
	};
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>予約状況（会社用）</title>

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
    align-items: center;
    margin: 30px 0;
    gap: 16px;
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
/* 変更 */
.btn-Edit {
    background-color: #F39C12;
    color: #FFFFFF;
    border: 2px solid #F39C12;
    padding: 14px 30px;
    border-radius: 30px;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
}

.btn-Edit:hover {
    background-color: #D68910;
}


</style>

<script>
let deleteDate = "";
let deleteTime = "";
let reservationId = "";

function openModal(cell) {
    deleteDate = cell.dataset.date;
    deleteTime = cell.dataset.time;
    reservationId = cell.dataset.id;

    document.getElementById("modal-info").innerText =
        cell.dataset.info;

    document.getElementById("modal-bg").style.display = "flex";
}

function closeModal() {
    document.getElementById("modal-bg").style.display = "none";
}

function deleteReservation() {
    if (!confirm("この予約を削除します。よろしいですか？")) return;

    location.href =
        "Corporation_data_ReservationStatus_Servlet" +
        "?date=" + encodeURIComponent(deleteDate) +
        "&time=" + encodeURIComponent(deleteTime);
}

function EditReservation() {
    location.href =
        "Corporation_Reservation_Edit_Load_Servlet" +
        "?id=" + encodeURIComponent(reservationId);
}
</script>



</head>

<body>

<h2>
予約状況（<%= dateList.get(0) %> ～ <%= dateList.get(dateList.size() - 1) %>）
</h2>

<div class="nav-area">

    <div>
        <a class="week-btn"
           href="?week=<%= weekOffset - 1 %>">◀ 前の週</a>

        <a class="week-btn"
           href="?week=<%= weekOffset + 1 %>">次の週 ▶</a>
    </div>

   <button class="btn-outline-blue"
        onclick="location.href='Corporation_Start_Servlet'">
    戻る
   </button>
   

</div>


 <div class="table-wrapper">
<table>
  <tr>
    <th>時間＼日付</th>

    <%
        java.text.SimpleDateFormat sdf =
            new java.text.SimpleDateFormat("yyyy-MM-dd");
        java.text.SimpleDateFormat displayFormat =
            new java.text.SimpleDateFormat("M月d日（E）", java.util.Locale.JAPAN);

        // 今日の日付（yyyy-MM-dd）
        String today =
            new java.text.SimpleDateFormat("yyyy-M-d")
                .format(new java.util.Date());

        for (String date : dateList) {
            String displayDate = displayFormat.format(sdf.parse(date));
            boolean isToday = date.equals(today);
        %>
            <th class="<%= isToday ? "today-header" : "" %>">
                <%= displayDate %>
            </th>
        <%
        }
        %>

</tr>
  
  <% for (String time : times) { %>
<tr>
    <th><%= time %></th>
    
    <% for (String date : dateList) {
        String key = date + "_" + time;
        boolean reserved = reservedSet.contains(key);
        String info = reservationInfoMap.get(key);
        Object reserverIdObj = reservationIdMap.get(key);
        String reserverId = (reserverIdObj != null) ? String.valueOf(reserverIdObj) : "";

        // 曜日判定（1=月曜, 2=火曜,...）
        java.text.SimpleDateFormat dayFormat = new java.text.SimpleDateFormat("u"); 
        int dayOfWeek = Integer.parseInt(dayFormat.format(sdf.parse(date)));
        boolean isTuesday = (dayOfWeek == 2);

        java.text.SimpleDateFormat timeFormat = new java.text.SimpleDateFormat("HH:mm");
        String nowTime = timeFormat.format(new java.util.Date());
        
        String tdClass;
        boolean isPast = false;

        // 火曜日判定
        if (isTuesday) {
            tdClass = "tuesday";
        } else {
            // 時間が過ぎているか判定
            if (sdf.parse(date).equals(sdf.parse(today))) { // 今日の日付のみ比較
                if (time.compareTo(nowTime) <= 0) {
                    isPast = true;
                }
            } else if (sdf.parse(date).before(sdf.parse(today))) {
                // 今日より前の日付
                isPast = true;
            }

            if (isPast) {
                tdClass = "past-time";
            } else {
                tdClass = reserved ? "reserved" : "available";
            }
        }

    %>

    <td class="<%= tdClass %>"
    <% if (!isTuesday && !isPast && reserved && info != null) { %>
        data-info="<%= info
            .replace("&", "&amp;")
            .replace("\"", "&quot;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
        %>"
        data-date="<%= date %>"
        data-time="<%= time %>"
        data-id="<%= reserverId != null ? reserverId : "" %>"
        onclick="openModal(this)"
    <% } else if (!isTuesday && !isPast) { %>
        onclick="location.href='corporation_reservation.jsp?date=<%= date %>&time=<%= time %>'"
    <% } %>
>
    <%= isTuesday || isPast ? "-" : (reserved ? "×" : "〇") %>
    </td>
   

    <% } %>
</tr>
<% } %>
  
</table>


<div id="modal-bg" class="modal-bg">
    <div class="modal">
        <h3>予約詳細</h3>

        <div class="modal-info-box">
            <p id="modal-info"></p>
        </div>
        
        <div class="modal-btn-area">
            <button class="btn-delete" onclick="deleteReservation()">削除</button>
            <button class="btn-Edit" onclick="EditReservation()">変更</button>
            <button class="btn-outline-blue" onclick="closeModal()">閉じる</button>
        </div>
        
        
    </div>
</div>



</div>

</body>
</html>