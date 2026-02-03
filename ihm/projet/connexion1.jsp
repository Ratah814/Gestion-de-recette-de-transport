<%-- 
    Document   : connexion1
    Created on : 2 juin 2024, 15:05:58
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Afficher le mot de passe avec checkbox</title>
</head>
<body>
    <form>
        <label for="password">Mot de passe :</label>
        <input type="password" id="password" name="password">
        <input type="checkbox" id="showPassword" onclick="togglePassword()"> Afficher le mot de passe
    </form>

    <script>
        function togglePassword() {
            var passwordField = document.getElementById("password");
            var showPasswordCheckbox = document.getElementById("showPassword");

            if (showPasswordCheckbox.checked) {
                passwordField.type = "text";
            } else {
                passwordField.type = "password";
            }
        }
    </script>
</body>
</html>
