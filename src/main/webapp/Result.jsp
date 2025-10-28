<%@ page language="java" contentType="text-html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Quiz Results</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <%
        Integer scoreObj = (Integer) request.getAttribute("score");
        Integer totalObj = (Integer) request.getAttribute("total");
        
        // Add a check for null, which is good practice
        int score = (scoreObj != null) ? scoreObj : 0;
        int total = (totalObj != null) ? totalObj : 0;
        %>
        
        <h2>Quiz Complete!</h2>
        
        <p>Your final score is:</p>
        <div class="result-score">
            <%=score%> / <%=total%>
        </div>
        
        <p>Great job! You can try again or return to the home page.</p>
        <a href="index.html" class="btn">Play Again</a>
    </div>
</body>
</html>