<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Profile Submission</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0faff;
            margin: 0;
            padding: 20px;
        }

        .container {
            width: 60%;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #008cff;
            margin-bottom: 10px;
        }

        h3 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        .row {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
        }

        .field {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .label {
            font-weight: bold;
            margin-bottom: 5px;
            font-size: 18px;
        }

        .value {
            font-size: 20px;
        }

        .self-intro {
            background: #f9f9f9;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 18px;
            min-height: 60px;
        }

        .full-width {
            flex: 1 1 100%;
        }

        hr {
            margin: 20px 0;
            border: 0;
            border-top: 1px solid #ccc;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: #008cff;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #006fd1;
        }

        @media (max-width: 700px) {
            .row {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Profile Submission Successful!</h1>
    <h3>Thank you for submitting your details. Here is the information we recorded:</h3>

    <form>
        <h3>Submitted Details</h3>
        <hr>

        <div class="row">
            <div class="field">
                <div class="label">Name:</div>
                <div class="value">${profile.name}</div>
            </div>
            <div class="field">
                <div class="label">Student ID:</div>
                <div class="value">${profile.studentId}</div>
            </div>
        </div>

        <div class="row">
            <div class="field">
                <div class="label">Program:</div>
                <div class="value">${profile.programme}</div>
            </div>
            <div class="field">
                <div class="label">Email:</div>
                <div class="value">${profile.email}</div>
            </div>
        </div>

        <div class="row">
            <div class="field full-width">
                <div class="label">Hobbies:</div>
                <div class="value">${profile.hobby}</div>
            </div>
        </div>

        <hr>

        <div class="row">
            <div class="field full-width">
                <div class="label">Self-Introduction:</div>
                <div class="self-intro">${profile.introduction}</div>
            </div>
        </div>
            
        <button type="button" onclick="window.location.href='add_student.html';">Enter new student profile</button>
        <a href="viewProfile.jsp" style="display:inline-block; margin-top:20px; padding:10px 20px; background:green; color:white; text-decoration:none; border-radius:5px;">
           back
        </a>

    </form>
</div>
</body>
</html>
