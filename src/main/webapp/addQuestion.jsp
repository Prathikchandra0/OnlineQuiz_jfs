<%@ page language="java" contentType="text-html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Add New Question</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h2>Add a New Question</h2>
        <p>Fill out the form below to add a question to the database.</p>
        
        <form action="AddQuestionServlet" method="post" class="add-question-form">
            
            <div class="form-group">
                <label for="question">Question Text:</label>
                <input type="text" id="question" name="question" required>
            </div>
            
            <div class="form-group">
                <label for="opt1">Option 1:</label>
                <input type="text" id="opt1" name="option1" required>
            </div>
            
            <div class="form-group">
                <label for="opt2">Option 2:</label>
                <input type="text" id="opt2" name="option2" required>
            </div>
            
            <div class="form-group">
                <label for="opt3">Option 3:</label>
                <input type="text" id="opt3" name="option3" required>
            </div>
            
            <div class="form-group">
                <label for="opt4">Option 4:</label>
                <input type="text" id="opt4" name="option4" required>
            </div>
            
            <div class="form-group">
                <label for="correct">Correct Option (must match one above):</label>
                <input type="text" id="correct" name="correctoption" required>
            </div>
            
            <input type="submit" value="Add Question">
        </form>
        <br>
        <a href="index.html">Back to Home</a>
    </div>
</body>
</html>