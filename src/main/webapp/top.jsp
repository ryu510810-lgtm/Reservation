<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>

/* ===== 既存CSS（そのまま） ===== */
body {
    margin: 0;
    font-family: "Hiragino Kaku Gothic ProN", "Meiryo", sans-serif;
    background-color: #ffffff;
    color: #333;
    height: 100vh;
    overflow: hidden;
}

.sidebar {
    width: 200px;
    min-height: 100vh;
    padding: 20px;
    background-color: #f8f8f8;
    box-sizing: border-box;
    position: fixed;
    top: 0;
    left: 0;
    width: 200px;
    height: 100vh;
}

.nav-button {
    width: 100%;
    padding: 12px 0;
    font-size: 16px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

.btn-booking {
    background-color: #d32f2f;
    color: #fff;
}

.btn-history {
    background-color: #9e9e9e;
    color: #fff;
}

.btn-logout {
    background-color: #cfcfcf;
    color: #333;
}

.main-content {
    margin-left: 200px;
    height: 100vh;    
    overflow-y: auto; 
    background-color: #ffffff;
}

/* ===== ここからメイン表示用 ===== */

/* ヒーロー */
.hero {
    background-color: #d32f2f;
    padding: 50px;
}

.hero-inner {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 40px;
}

.hero-text {
    color: #fff;
    max-width: 480px;
}

.hero-text h1 {
    font-size: 26px;
    margin-bottom: 20px;
}

.hero-text p {
    font-size: 14px;
    margin-bottom: 30px;
}

.hero-btn {
    display: inline-block;
    background: #fff;
    color: #d32f2f;
    padding: 12px 26px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
}

.hero-image img {
    width: 500px;
    border-radius: 14px;
}

/* サービス */
.services {
    padding: 60px 40px;
}

.services h2 {
    text-align: center;
    font-size: 24px;
    margin-bottom: 10px;
}

.services .subtitle {
    text-align: center;
    font-size: 14px;
    color: #555;
    margin-bottom: 40px;
}

.service-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 30px;
}

.service-card {
    border: 1px solid #e0e0e0;
    border-radius: 16px;
    padding: 26px;
}

.service-card h3 {
    font-size: 18px;
    margin-bottom: 12px;
}

.service-card p {
    font-size: 14px;
    color: #555;
    margin-bottom: 18px;
}

.service-card dl {
    font-size: 14px;
    margin-bottom: 20px;
}

.service-card dt {
    float: left;
    clear: left;
}

.service-card dd {
    margin-left: 90px;
    margin-bottom: 6px;
}

.service-btn {
    display: block;
    background-color: #d32f2f;;
    color: #fff;
    text-align: center;
    padding: 12px;
    border-radius: 10px;
    text-decoration: none;
    font-weight: bold;
}

</style>

<title>予約サイト</title>
</head>

<body>

<jsp:include page="sidebar.jsp" />

<!-- ===== メインコンテンツ ===== -->
<div class="main-content">

    <!-- ヒーロー -->
    <section class="hero">
        <div class="hero-inner">
            <div class="hero-text">
                <h1>お客様の大切な愛車を<br>丁寧にメンテナンス</h1>
                <p>
                    創業30年の実績と確かな技術で、<br>
                    車検・修理・メンテナンスまで幅広く対応いたします。
                </p>
                <a href="reservation.jsp" class="hero-btn">今すぐ予約する</a>
            </div>

            <div class="hero-image">
                <img src="img/engine.png" alt="エンジン">
            </div>
        </div>
    </section>

    <!-- サービス一覧 -->
    <section class="services">
        <h2>サービス一覧</h2>
        <p class="subtitle">お客様のニーズに合わせた様々なサービスをご用意しております</p>

        <div class="service-grid">

            <div class="service-card">
                <h3>車検</h3>
                <p>法定24ヶ月点検を含む車検整備を行います。</p>
                <dl>
                    <dt>所要時間：</dt><dd>1-2日</dd>
                </dl>
                <a class="service-btn" href="Top_Servlet?service=車検">このサービスを予約</a>
            </div>

            <div class="service-card">
                <h3>オイル交換</h3>
                <p>エンジンオイル・フィルター交換。</p>
                <dl>
                    <dt>所要時間：</dt><dd>30分</dd>
                </dl>
                <a class="service-btn" href="Top_Servlet?service=オイル交換">このサービスを予約</a>
            </div>

            <div class="service-card">
                <h3>定期点検</h3>
                <p>エンジンオイル交換・タイヤの空気圧の調整を行います。</p>
                <dl>
                    <dt>所要時間：</dt><dd>1時間</dd>
                </dl>
                <a class="service-btn" href="Top_Servlet?service=定期点検">このサービスを予約</a>
            </div>

        </div>
    </section>
    

</div>

</body>
</html>
