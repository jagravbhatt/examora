
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add New Question</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 600px;
            margin: 30px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        label {
            display: block;
            font-weight: bold;
            margin-top: 15px;
        }

        input, textarea, select {
            width: 100%;
            padding: 10px;
            margin-top: 7px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        textarea {
            resize: vertical;
        }

        button {
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 20px;
        }

        .save {
            background: green;
            color: white;
        }

        .reset {
            background: gray;
            color: white;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: blue;
        }
    </style>
</head>

<body>

<%@ include file="sidebar.jsp" %>

<div class="container">

    <h2>Add New Question</h2>

    <form action="${pageContext.request.contextPath}/questionbank/save"
          method="post">

        <label>Subject:</label>
        <input type="text"
               name="subject"
               placeholder="Enter Subject Name"
               required>

        <label>Question:</label>
        <textarea name="question"
                  rows="4"
                  placeholder="Enter Your Question"
                  required></textarea>

        <label>Option A:</label>
        <input type="text" name="optionA"
               placeholder="Enter Option A" required>

        <label>Option B:</label>
        <input type="text" name="optionB"
               placeholder="Enter Option B" required>

        <label>Option C:</label>
        <input type="text" name="optionC"
               placeholder="Enter Option C" required>

        <label>Option D:</label>
        <input type="text" name="optionD"
               placeholder="Enter Option D" required>

        <label>Correct Answer:</label>
        <select name="correctAnswer" required>
            <option value="">Select Correct Answer</option>
            <option value="A">Option A</option>
            <option value="B">Option B</option>
            <option value="C">Option C</option>
            <option value="D">Option D</option>
        </select>

        <button type="submit" class="save">
            Save Question
        </button>

        <button type="reset" class="reset">
            Reset
        </button>

    </form>

    <a class="back"
       href="${pageContext.request.contextPath}/questionbank/list">
        Back to Question Bank
    </a>

</div>

</body>
</html>
