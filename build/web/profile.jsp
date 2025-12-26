<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile</title>

    <style>
        body {
            background: #FFF8C6; 
            font-family: Arial;
            margin: 0;
            padding: 20px;
        }

        .grid {
            display: grid;
            grid-template-columns: 1fr 2fr;
            grid-gap: 20px;
        }

        .card {
            background: white;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 2px 8px #ddd;
        }

        .profile-pic {
            width: 120px;
            border-radius: 50%;
            display: block;
            margin: auto;
        }

        .name {
            text-align: center;
            font-size: 20px;
            font-weight: bold;
        }

        .label-title {
            font-size: 22px;
            font-weight: bold;
            color: #ff77aa; 
            margin-bottom: 10px;
        }

        .info-row {
            display: flex;
            padding: 8px 0;
            border-bottom: 1px solid #eee;
        }
        .info-row span:first-child {
            width: 150px;
            font-weight: bold;
        }

        .social-item {
            display: flex;
            margin-bottom: 12px;
            align-items: center;
        }
        .social-item img {
            width: 22px;
            margin-right: 10px;
        }

        .progress-container {
            margin-bottom: 15px;
        }

        .progress-label {
            font-weight: bold;
        }

        .progress-bar {
            width: 100%;
            height: 10px;
            background: #eee;
            border-radius: 10px;
            margin-top: 5px;
        }

        .progress-fill {
            height: 10px;
            background: #6aa6ff;
            border-radius: 10px;
        }

        .buttons {
            text-align: center;
            margin-top: 15px;
        }
        .btn {
            padding: 8px 15px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            margin: 5px;
        }
        .follow-btn {
            background: #5AA9FF;
            color: white;
        }
        .message-btn {
            background: #FF8DBA;
            color: white;
        }
        .assignment-title {
    font-size: 20px;
    margin-bottom: 15px;
}

.assignment-title .left {
    color: #ff69b4;           
    font-style: italic;      
    text-transform: lowercase; 
}

.assignment-title .right {
    color: black;
    font-weight: bold;
    text-transform: uppercase; 
}
.view-all-container {
    text-align: center;
    margin-top: 30px;
}

.view-all-btn {
    background: #6aa6ff;
    color: white;
    padding: 12px 25px;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    cursor: pointer;
}
.view-all-btn:hover {
    background: #4d8cff;
}

    </style>

    <script>
        function followUser() {
            alert("You have followed this profile!");
        }

        function messageUser() {
            let msg = prompt("Enter your message:");
            if(msg) alert("Message sent!");
        }
    </script>

</head>
<body>

<div class="grid">

 
    <div class="card">
        <img src="image/profile2.png" class="profile-pic">

        <p class="name"><%= request.getAttribute("nameUpper") %></p>
        <p style="text-align:center;"><%= request.getAttribute("program") %></p>
        <p style="text-align:center;"><%= request.getAttribute("studentId") %></p>

        <div class="buttons">
            <button class="btn follow-btn" onclick="followUser()">Follow</button>
            <button class="btn message-btn" onclick="messageUser()">Message</button>
        </div>
    </div>



    <div class="card">
        <div class="label-title">PERSONAL INFORMATION</div>

        <div class="info-row">
            <span>Full Name:</span>
            <span><%= request.getAttribute("name") %></span>
        </div>

        <div class="info-row">
            <span>Student ID:</span>
            <span><%= request.getAttribute("studentId") %></span>
        </div>

        <div class="info-row">
            <span>Program:</span>
            <span><%= request.getAttribute("program") %></span>
        </div>

        <div class="info-row">
            <span>Email:</span>
            <span><%= request.getAttribute("email") %></span>
        </div>
    </div>




  
    <div class="card">

        <div class="social-item">
            <img src="image/arrow.png">
            <span>Website: <%= request.getAttribute("website") %></span>
        </div>

        <div class="social-item">
            <img src="image/github.png">
            <span>Github: <%= request.getAttribute("github") %></span>
        </div>

        <div class="social-item">
            <img src="image/twitter.png">
            <span>Twitter: <%= request.getAttribute("twitter") %></span>
        </div>

        <div class="social-item">
            <img src="image/instagram.png">
            <span>Instagram: <%= request.getAttribute("instagram") %></span>
        </div>

        <div class="social-item">
            <img src="image/facebook.png">
            <span>Facebook: <%= request.getAttribute("facebook") %></span>
        </div>

    </div>





   
    <div class="card">

        <div class="assignment-title">
    <span class="left">assignment</span>
    <span class="right">project status</span>
</div>

        <div class="progress-container">
            <div class="progress-label">Web Design</div>
            <div class="progress-bar"><div class="progress-fill" style="width:80%;"></div></div>
        </div>

        <div class="progress-container">
            <div class="progress-label">Website Markup</div>
            <div class="progress-bar"><div class="progress-fill" style="width:60%;"></div></div>
        </div>

        <div class="progress-container">
            <div class="progress-label">Mobile Template</div>
            <div class="progress-bar"><div class="progress-fill" style="width:70%;"></div></div>
        </div>

        <div class="progress-container">
            <div class="progress-label">Backend API</div>
            <div class="progress-bar"><div class="progress-fill" style="width:50%;"></div></div>
        </div>

    </div>

</div>
<div style="text-align:center; margin: 40px 0;">
    <a href="viewProfiles.jsp">
        <button style="
            background:#6aa6ff;
            color:white;
            padding:12px 30px;
            border:none;
            border-radius:10px;
            font-size:16px;
            cursor:pointer;">
            View All Profiles
        </button>
    </a>
</div>

</body>
</html>
