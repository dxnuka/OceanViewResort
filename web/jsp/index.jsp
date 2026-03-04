
<nav class="navbar">
    <a href="index.jsp" class="navbar-brand">
        <img src="../images/logo/lb.png" alt="OceanView Resort Logo" />
    </a>
    <a href="<%=request.getContextPath()%>/staffDashboard" class="dashboard-btn">Dashboard</a>
</nav>

<style>

    .navbar {
        position: relative;
        width: 100%;
        height: 90px;
        background: linear-gradient(135deg, #F5E1A4, #E6C97D);
        display: flex;
        justify-content: center;
        align-items: center;
        box-shadow: 0 4px 10px rgba(0,0,0,0.25);
        z-index: 999;
    }

    .navbar .navbar-brand img {
        height: 70px;
        transition: transform 0.3s ease, filter 0.3s ease;
    }

    .navbar .navbar-brand:hover img {
        transform: scale(1.1);
        filter: drop-shadow(0 0 6px #001f5c);
    }


    .navbar .dashboard-btn {
        position: absolute;
        right: 20px;
        padding: 10px 25px;
        background-color: #003366;
        color: #F5E1A4;
        font-weight: bold;
        border-radius: 6px;
        text-decoration: none;
        transition: all 0.3s ease;
    }

    .navbar .dashboard-btn:hover {
        background-color: #001f3c;
        color: #FFD700;
        transform: scale(1.05);
        box-shadow: 0 0 10px rgba(212,175,55,0.6);
    }


    @media(max-width:768px){
        .navbar .dashboard-btn {
            padding: 8px 18px;
            font-size: 14px;
        }

        .navbar .navbar-brand img {
            height: 55px;
        }
    }
</style>

<section class="hero">
    <div class="overlay">
        <h1>Escape to OceanView Resort</h1>
        <p>Indulge in timeless elegance, breathtaking views, and unparalleled hospitality at the edge of the sea.</p>
        <a href="jsp/register.jsp" class="btn">Book Now</a>
    </div>
</section>

<style>

    html, body {
        margin: 0;
        padding: 0;
    }

    .hero {
        height: 90vh;
        background: url('../images/h7.jpg') center center/cover no-repeat;
        position: relative;
        display: flex;
        align-items: flex-end; /* move overlay towards bottom */
        justify-content: center;
        color: #fff;
        overflow: hidden;
    }


    .hero .overlay {
        text-align: center;
        background: rgba(0,0,0,0.4);
        padding: 10px 45px 25px;
        border-radius: 12px;
        margin-bottom: 25px; /* distance from bottom */
        transition: all 0.5s ease;
    }

    .hero .overlay:hover {
        transform: scale(1.05) translateY(-5px);
        background: linear-gradient(135deg, #020d2e, #08143a, #D4AF37);
        box-shadow: 0 10px 25px rgba(212,175,55,0.6), 0 0 20px rgba(255, 215, 0, 0.3);
    }


    .hero h1 {
        font-size: 54px;
        font-weight: 900;
        margin-bottom: 20px;
        letter-spacing: 2px;
        transition: all 0.5s ease;
        color: #fff;
        -webkit-text-stroke: 1px #D4AF37;
        text-shadow: 0 0 5px #001f5c, 2px 2px 12px rgba(212,175,55,0.8);
    }


    .hero .overlay:hover h1 {
        background: linear-gradient(45deg, #ffffff, #D4AF37, #08143a, #D4AF37);
        background-size: 300% 300%;
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        -webkit-text-stroke: 1px #fff;
        animation: shimmer 4s linear infinite;
        transform: scale(1.1);
    }

    @keyframes shimmer {
        0% {background-position: 0% 50%;}
        50% {background-position: 100% 50%;}
        100% {background-position: 0% 50%;}
    }


    .hero p {
        font-size: 22px;
        margin-bottom: 30px;
        transition: all 0.5s ease;
    }

    .hero .overlay:hover p {
        transform: scale(1.05);
        color: #fffacd; /* soft gold */
        text-shadow: 0 0 10px #D4AF37, 1px 1px 5px rgba(0,0,0,0.7);
    }

    .btn {
        background: #D4AF37;
        color: #0A194A;
        padding: 14px 35px;
        border-radius: 8px;
        text-decoration: none;
        font-weight: bold;
        transition: all 0.3s ease;
    }

    .btn:hover {
        background: #ffd700;
        transform: scale(1.1);
        box-shadow: 0 0 20px rgba(212,175,55,0.8);
    }
</style>

<section class="rooms">
    <div class="container">
        <h2>What We Offer</h2>

        <div class="cards">

            <div class="card">
                <img src="../images/rh4.jpg" alt="Room">
                <h3>Luxury Rooms</h3>
                <p>Spacious suites with private balcony overlooking the sea or garden with modern amenities for a restful retreat.</p>
            </div>

            <div class="card">
                <img src="../images/s5.jpg" alt="Garden">
                <h3>Serene Gardens</h3>
                <p>A peaceful escape with lush greenery, quiet spots and a tranquil atmosphere perfect for unwinding.</p>
            </div>

            <div class="card">
                <img src="../images/h5.jpg" alt="Dining">
                <h3>Fine Dining</h3>
                <p>A multi-sensory experience featuring meticulously crafted gourmet cuisine designed for unforgettable moments.</p>
            </div>

            <div class="card">
                <img src="../images/s4.jpg" alt="Pool">
                <h3>Outdoor Pool</h3>
                <p>An oasis where crystal-clear waters meet the horizon, offering relaxation and unrivaled scenery.</p>
            </div>

        </div>
    </div>
</section>

<style>



    .rooms{
        position:relative;
        overflow:hidden;

        padding:120px 20px;

        background:linear-gradient(
                135deg,
                #010822 0%,
                #041c54 35%,
                #0A194A 65%,
                #0f2f7a 100%
        );

        color:#D4AF37;
        text-align:center;
    }


    .rooms::before{
        content:"";
        position:absolute;
        inset:0;

        background:radial-gradient(
                circle at top right,
                rgba(212,175,55,0.15),
                transparent 60%
        );

        pointer-events:none;
    }



    .rooms h2{
        font-family: Georgia,"Times New Roman",serif;
        font-size:48px;
        font-weight:900;
        letter-spacing:3px;
        text-transform:uppercase;

        margin-bottom:70px;

        color:#001f5c;

        -webkit-text-stroke:1px white;

        text-shadow:
                0 0 10px #D4AF37,
                2px 2px 18px rgba(212,175,55,0.9),
                4px 4px 30px rgba(0,0,0,0.8);


        transition:
                transform 0.4s ease,
                text-shadow 0.4s ease,
                letter-spacing 0.4s ease;
    }


    .rooms h2:hover{
        transform:scale(1.12);
        letter-spacing:5px;

        text-shadow:
                0 0 15px #ffd700,
                0 0 30px rgba(212,175,55,1),
                4px 4px 35px rgba(0,0,0,0.9);
    }



    .cards{
        display:flex;
        justify-content:center;
        gap:35px;
        flex-wrap:wrap;
    }



    .card{
        background:linear-gradient(
                180deg,
                #041c54 0%,
                #0a2a7a 50%,
                #caa52e 120%
        );

        background-size:200% 200%;

        border:1px solid rgba(212,175,55,0.6);
        border-radius:14px;
        overflow:hidden;
        width:300px;

        transition:
                transform 0.4s ease,
                box-shadow 0.4s ease,
                background-position 0.8s ease;

        box-shadow:
                0 10px 25px rgba(0,0,0,0.5);
    }

    .card:hover{
        transform:translateY(-12px) scale(1.05);
        background-position:right bottom;

        box-shadow:
                0 20px 40px rgba(0,0,0,0.75),
                0 0 18px rgba(212,175,55,0.6);
    }


    .card img{
        width:100%;
        height:220px;
        object-fit:cover;
        transition:transform 0.6s ease;
    }

    .card:hover img{
        transform:scale(1.1);
    }



    .card h3{
        margin:18px 0 10px;
        color:#caa52e;
        font-size:22px;
        font-weight:bold;
        letter-spacing:1px;
    }



    .card p{
        padding:0 20px 22px;
        color:#e6e6e6;
        line-height:1.6;
    }

</style>

<section class="about">
    <div class="container">
        <h2>Experience world-class hospitality and serene ocean views at OceanView Resort.
            Our luxury suites, fine dining, and exclusive amenities are designed for comfort
            and elegance.</h2>
        <p>

        </p>
    </div>
</section>

<style>

    .about{
        height: 80vh;
        display:flex;
        align-items:center;
        justify-content:center;

        background: url('../images/s6.jpg') center center/cover no-repeat;
        position: relative;
        text-align:center;
    }


    .about::before{
        content:"";
        position:absolute;
        inset:0;
        background:rgba(0,0,0,0.35);
    }


    .about .container{
        position:relative;
        z-index:2;
        width: 100vh;
    }


    .about h2{
        font-family: Georgia, "Times New Roman", serif;

        font-size:24px;
        font-weight:900;
        letter-spacing:2px;
        text-transform:uppercase;
        cursor:default;

        margin-bottom:20px;

        color:white;

        -webkit-text-stroke:1px #D4AF37;

        text-shadow:
                0 0 8px #001f5c,
                2px 2px 12px rgba(212,175,55,0.9),
                4px 4px 20px rgba(0,0,0,0.7);

        transition:
                transform 0.4s ease,
                letter-spacing 0.4s ease,
                text-shadow 0.4s ease,
                background 0.5s ease;
    }


    .about h2:hover{

        transform:scale(1.15);
        letter-spacing:4px;


        background:linear-gradient(
                45deg,
                #ffffff,
                #D4AF37,
                #0A194A,
                #D4AF37
        );

        background-size:300% 300%;
        -webkit-background-clip:text;
        -webkit-text-fill-color:transparent;


        -webkit-text-stroke:1.2px #ffffff;

        text-shadow:
                0 0 5px #001f5c,
                0 0 12px #D4AF37,
                2px 2px 18px rgba(0,0,0,0.9),
                -1px -1px 3px rgba(0,0,0,0.7);
    }

    .about p{
        font-size:22px;
        max-width:850px;
        margin:0 auto;

        color:#001f5c;

        -webkit-text-stroke:0.5px white;
        text-shadow:
                2px 2px 5px rgba(0,0,0,0.6);
    }

</style>


<footer>
    <div class="footer-container">
        <div class="footer-left">
            <p>&copy; 2026 OceanView Resort. All rights reserved.</p>
            <p>Contact: info@oceanviewlk.com | +94 11 123 4567</p>
        </div>
        <div class="footer-right">
            <a href="https://www.facebook.com" class="social">
                <img src="../images/sm/fb.png" alt="Facebook" />
            </a>
            <a href="https://www.instagram.com" class="social">
                <img src="../images/sm/ig.png" alt="Instagram" />
            </a>
            <a href="https://www.google.com/maps" class="social">
                <img src="../images/sm/loc.png" alt="Maps" />
            </a>
            <a href="https://www.tiktok.com" class="social">
                <img src="../images/sm/tik.png" alt="TikTok" />
            </a>
        </div>
    </div>
</footer>

<style>

    footer {
        background: #0A194A;
        color: #D4AF37;
        padding: 30px 20px;
        font-family: Georgia, "Times New Roman", serif;
    }


    footer .footer-container {
        position: relative;
        max-width: 1200px;
        margin: 0 auto;
        text-align: center;
    }

    footer .footer-left {
        display: inline-block;
    }

    footer .footer-right {
        position: absolute;
        right: 20px;
        top: 50%;
        transform: translateY(-50%);
        display: flex;
        gap: 15px;
    }

    footer .footer-right a.social img {
        width: 28px;
        height: 28px;
        display: block;
        transition: transform 0.3s ease, filter 0.3s ease;
    }


    footer .footer-right a.social:hover img {
        transform: scale(1.2);
        filter: drop-shadow(0 0 5px #ffd700);
    }


    @media(max-width: 768px){
        footer .footer-container {
            flex-direction: column;
            gap: 15px;
        }
        footer .footer-right {
            justify-content: center;
        }
    }
</style>