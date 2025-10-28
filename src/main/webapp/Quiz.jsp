<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Online Quiz</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: white;
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 40px;
            border: 1px solid #e0e0e0;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
            font-size: 28px;
            border-bottom: 3px solid #667eea;
            padding-bottom: 15px;
        }

        .quiz-form {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }

        .question-block {
            background: #f8f9fa;
            padding: 25px;
            border-radius: 10px;
            border-left: 4px solid #667eea;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .question-block:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.2);
        }

        .question-block b {
            display: block;
            font-size: 18px;
            color: #2c3e50;
            margin-bottom: 15px;
            line-height: 1.6;
        }

        .option {
            display: flex;
            align-items: center;
            padding: 12px 15px;
            margin: 8px 0;
            background: white;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .option:hover {
            border-color: #667eea;
            background: #f0f4ff;
            transform: translateX(5px);
        }

        .option input[type="radio"] {
            width: 20px;
            height: 20px;
            margin-right: 12px;
            cursor: pointer;
            accent-color: #667eea;
        }

        .option:has(input[type="radio"]:checked) {
            background: #667eea;
            color: white;
            border-color: #667eea;
            font-weight: 500;
        }

        input[type="submit"] {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 40px;
            font-size: 18px;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }

        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
        }

        input[type="submit"]:active {
            transform: translateY(0);
        }

        @media (max-width: 768px) {
            .container {
                padding: 20px;
            }

            h2 {
                font-size: 24px;
            }

            .question-block {
                padding: 15px;
            }

            .question-block b {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Online Quiz - Answer All Questions</h2>

        <%
        List<Map<String, String>> questions = (List<Map<String, String>>) request.getAttribute("questions");
        int i = 1;
        %>

        <form action="ResultServlet" method="post" class="quiz-form">
            <input type="hidden" name="total" value="<%=questions.size()%>">
            
            <% for (Map<String, String> q : questions) { %>
                <div class="question-block">
                    <b>Q<%=i%>. <%=q.get("question")%></b>
                    
                    <label class="option">
                        <input type="radio" name="ans<%=i%>" value="<%=q.get("option1")%>" required>
                        <span><%=q.get("option1")%></span>
                    </label>
                    
                    <label class="option">
                        <input type="radio" name="ans<%=i%>" value="<%=q.get("option2")%>" required>
                        <span><%=q.get("option2")%></span>
                    </label>
                    
                    <label class="option">
                        <input type="radio" name="ans<%=i%>" value="<%=q.get("option3")%>" required>
                        <span><%=q.get("option3")%></span>
                    </label>
                    
                    <label class="option">
                        <input type="radio" name="ans<%=i%>" value="<%=q.get("option4")%>" required>
                        <span><%=q.get("option4")%></span>
                    </label>
                    
                    <input type="hidden" name="correct<%=i%>" value="<%=q.get("correct_answer")%>">
                </div>
            <% i++; } %>
            
            <input type="submit" value="Submit Quiz">
        </form>
    </div>
</body>
</html>