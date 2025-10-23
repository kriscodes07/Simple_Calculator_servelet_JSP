<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Calculator</title>
    <style>
        /* Overall page setup */
        body {
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #2fcdb6, #a2e13a);
            font-family: 'Segoe UI', sans-serif;
        }

        /* Calculator container */
        .calculator {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
            width: 350px;
            text-align: center;
        }

        /* Title */
        h1 {
            color: #2a5298;
            margin-bottom: 30px;
            font-size: 2rem;
            letter-spacing: 1px;
        }

        /* Input fields */
        input {
            width: 80%;
            padding: 10px;
            margin: 10px 0;
            font-size: 1rem;
            border: 2px solid #ccc;
            border-radius: 10px;
            outline: none;
            transition: 0.3s;
        }

        input:focus {
            border-color: #2a5298;
            box-shadow: 0 0 5px #2a5298;
        }

        /* Buttons container */
        .buttons {
            margin-top: 20px;
            display: flex;
            justify-content: space-around;
        }

        /* Buttons */
        button {
            background-color: #2a5298;
            color: white;
            font-size: 1.2rem;
            border: none;
            border-radius: 10px;
            padding: 10px 20px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background-color: #1e3c72;
            transform: scale(1.1);
        }

        /* Footer note (optional) */
        p {
            color: gray;
            font-size: 0.9rem;
            margin-top: 15px;
        }


        .madeby{
            color: #2fcdb6;
            font-size: 25px;
            font-family: "Bauhaus 93";
        }
    </style>
</head>
<body>

<div class="calculator">
    <h1>Simple Calculator</h1>
    <form action="HelloServlet" method="get">
        <input type="text" name="n1" placeholder="Enter first number" required><br>
        <input type="text" name="n2" placeholder="Enter second number" required ><br>

        <div class="buttons">
            <button name="bt1" value="1">+</button>
            <button name="bt2" value="2">-</button>
            <button name="bt3" value="3">*</button>
            <button name="bt4" value="4">/</button>
            <button name="bt5" value="clear">clear</button>
        </div>
    </form>

    <h1>ANS=<%=request.getParameter("result")%></h1>

    <p class="madeby"><b>Made by Krishna</b> </p>
</div>

</body>
</html>
