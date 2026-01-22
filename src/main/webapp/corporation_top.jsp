<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
    ArrayList<ArrayList<String>> todayList = 
        (ArrayList<ArrayList<String>>) request.getAttribute("todayList");
    String today = (String) request.getAttribute("today");
%>

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Top</title>
    <style>
        /* 全体設定 */
        body {
            margin: 0;
            font-family: "Segoe UI", "Hiragino Kaku Gothic ProN", "Meiryo", sans-serif;
            background-color: #F4F7F6; /* ベースカラー */
            color: #2C3E50;
        }

        /* サイドバー */
        .sidebar {
            width: 220px;
            height: 100vh;
            background-color: #2C3E50; /* メインカラー */
            padding: 20px;
            box-sizing: border-box;
            position: fixed;
            top: 0;
            left: 0;
        }

        /* サイドバー内の段落 */
        .sidebar p {
            margin: 0 0 15px 0;
        }

        /* ボタン共通 */
        .sidebar button {
            width: 100%;
            padding: 12px 0;
            background-color: #3498DB; /* プライマリーカラー */
            color: #ffffff;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        /* ホバー時 */
        .sidebar button:hover {
            background-color: #2f89c6;
        }

        /* メインコンテンツ */
        .main-content {
            margin-left: 220px; /* サイドバー分ずらす */
            padding: 30px;
            min-height: 100vh;
            background-color: #F4F7F6; /* ベースカラー */
        }

        /* ===== 予約テーブル ===== */
        .reservation-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: #FFFFFF;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 6px 14px rgba(0,0,0,0.15);
        }

        /* ヘッダー */
        .reservation-table th {
            background-color: #2C3E50;
            color: #FFFFFF;
            padding: 14px 10px;
            font-size: 15px;
            text-align: center;
        }

        /* データ行 */
        .reservation-table td {
            padding: 12px 10px;
            font-size: 14px;
            text-align: center;
            border-bottom: 1px solid #E0E0E0;
        }

        /* 行ホバー */
        .reservation-table tr:hover td {
            background-color: #F0F4F7;
        }

        /* 最終行の線を消す */
        .reservation-table tr:last-child td {
            border-bottom: none;
        }

        /* 台車ありを強調 */
        .trolley-yes {
            color: #E74C3C;
            font-weight: bold;
        }

        /* 台車なし */
        .trolley-no {
            color: #2C3E50;
        }

        /* スマホ対応 */
        @media screen and (max-width: 768px) {
            .reservation-table th,
            .reservation-table td {
                font-size: 13px;
                padding: 10px 6px;
            }
        }
    </style>
</head>
<body>

   <jsp:include page="corporation_sidebar.jsp" />

    <div class="main-content">
        <h2>本日の予約（<%= today %>）</h2>
        <table class="reservation-table">
            <tr>
                <th>時間</th>
                <th>名前</th>
                <th>詳細</th>
                <th>作業内容</th>
                <th>台車</th>
            </tr>

            <% if (todayList != null && !todayList.isEmpty()) { 
                   for (ArrayList<String> row : todayList) { %>
                <tr>
                    <td><%= row.get(0) %></td>
                    <td><%= row.get(1) %></td>
                    <td><%= row.get(2) %></td>
                    <td><%= row.get(3) %></td>
                    <td class="<%= "はい".equals(row.get(4)) ? "trolley-yes" : "trolley-no" %>">
                        <%= row.get(4) %>
                    </td>
                </tr>
            <%   } 
               } else { %>
                <tr>
                    <td colspan="5">本日の予約はありません</td>
                </tr>
            <% } %>
        </table>
    </div>

</body>
</html>
y