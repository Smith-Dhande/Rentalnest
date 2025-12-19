<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us | Rental Nest</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 0;
            color: #333;
        }

        header {
            background: #1E3D59;
            color: #fff;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 {
            margin: 0;
            font-size: 24px;
        }

        nav a {
            color: #fff;
            margin-left: 20px;
            text-decoration: none;
            font-weight: 500;
        }

        nav a:hover {
            text-decoration: underline;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            background: #fff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        h2 {
            color: #1E3D59;
            margin-bottom: 20px;
        }

        p {
            line-height: 1.7;
            font-size: 16px;
        }

        .team-section {
            margin-top: 40px;
        }

        .team-member {
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<header>
    <h1>Rental Nest</h1>
    <nav>
        <a href="home.jsp">Home</a>
        <a href="ListRoom.jsp">List Room</a>
        <a href="about.jsp">About Us</a>
        <a href="LogoutServlet">Logout</a>
    </nav>
</header>

<div class="container">
    <h2>About Rental Nest</h2>
    <p>
        <strong>Rental Nest</strong> is a user-friendly platform designed to simplify the process of renting and listing rooms.
        Whether you're a student looking for affordable housing or a property owner wanting to rent out rooms, Rental Nest is your go-to solution.
    </p>
    <p>
        Our mission is to make room rentals secure, fast, and hassle-free. The platform connects renters and owners directly, allowing
        transparent communication and a seamless booking process.
    </p>

    <div class="team-section">
        <h3>Our Team</h3>
        <p class="team-member"><strong>Project Developer:</strong> Sumit Vijay Dhande</p>
        <p class="team-member"><strong>Guided by:</strong> ChatGPT</p>
        <p class="team-member"><strong>Institution:</strong> Prof. Ram Meghe College Of Engg</p>
    </div>

    <p>
        This platform was developed as part of an academic project to demonstrate full-stack development, database integration,
        session handling, and servlet-JSP architecture using Java EE.
    </p>
</div>

</body>
</html>
