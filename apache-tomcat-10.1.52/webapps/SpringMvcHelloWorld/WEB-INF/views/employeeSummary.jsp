<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Summary</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .card{
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            width: 420px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        h1{
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        table{
            width: 100%;
            border-collapse: collapse;
        }

        th{
            text-align: left;
            padding: 10px;
            background-color: #3498db;
            color: white;
            width: 40%;
        }

        td{
            padding: 10px;
            background-color: #ecf0f1;
        }

        tr{
            border-bottom: 1px solid #ddd;
        }

        .back-link{
            display: block;
            margin-top: 20px;
            text-align: center;
            text-decoration: none;
            background-color: #27ae60;
            color: white;
            padding: 10px;
            border-radius: 6px;
            font-weight: bold;
        }

        .back-link:hover{
            background-color: #219150;
        }
    </style>

</head>
<body>

<div class="card">
    <h1>Registration Summary</h1>

    <table>
        <tr>
            <th>Name</th>
            <td>${employee.name}</td>
        </tr>

        <tr>
            <th>Email</th>
            <td>${employee.email}</td>
        </tr>

        <tr>
            <th>Contact Number</th>
            <td>${employee.contactNumber}</td>
        </tr>

        <tr>
            <th>Position</th>
            <td>${employee.position}</td>
        </tr>
    </table>

    <a class="back-link" href="${pageContext.request.contextPath}/register">
        Register Another Employee
    </a>

</div>

</body>
</html>