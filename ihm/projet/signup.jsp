<%-- 
    Document   : signup
    Created on : 1 mai 2024, 11:20:21
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
            if(request.getParameter("bouton")!= null){
                Connection con; 
                PreparedStatement pst;
                ResultSet res;
                String requete1 = "INSERT INTO `login`( `login`, `password`, `mail`, `tel`) VALUES (?,?,?,?)";
                                
                String login;
                login = request.getParameter("login");
                String password;
                password = request.getParameter("password");
                String mail;
                mail = request.getParameter("mail");
                String tel = request.getParameter("tel");
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                pst.setString(1,login);
                pst.setString(2,password);
                pst.setString(3,mail);
                pst.setString(4,tel);
                pst.executeUpdate();          
%>
                    <script>
                         alert("compte créer");
                        window.location.href="http://localhost:8080/projetJsp/ihm/projet/login.jsp";
                    </script>
               <%
                }
                   
        %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no, shrink-to-fit=no" name="viewport">
  <title></title>

  <link rel="stylesheet" href="../dist/modules/bootstrap/css/bootstrap.min.css">
  <link rel="stylesheet" href="../dist/modules/ionicons/css/ionicons.min.css">
  <link rel="stylesheet" href="../dist/modules/fontawesome/web-fonts-with-css/css/fontawesome-all.min.css">

  <link rel="stylesheet" href="../dist/css/demo.css">
  <link rel="stylesheet" href="../dist/css/style.css">
</head>
<style>
    #app {
  background-image: url('../dist/img/12.jpg');
  background-attachment: fixed;
  background-repeat: no-repeat;
  background-position: center;
  background-size: cover;
   height: 535px;
  width: 1120px;
 
}
</style>
<body>
  <div id="app">
      <section class="section" style="">
      
        <div class="row">
          <div class="col-12 col-sm-8 offset-sm-2 col-md-6 offset-md-3 col-lg-5 offset-lg-3 col-xl-4 offset-xl-4">
            <div class="login-brand">
              
            </div>

            <div class="card card-transparent">
              <div class="card-header"><h4>Création du compte</h4></div>

              <div class="card-body">
                <form method="POST" action="#" class="needs-validation" novalidate="">
                  <div class="form-group">
                    <label for="login">Nom admin</label>
                    <input id="login" type="text" class="form-control" name="login" tabindex="1" required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir votre nom admin
                    </div>
                  </div>
                   <div class="row">
                  <div class="form-group col-6">
                    <label for="password" class="d-block">mot de passe
                    </label>
                    <input id="password" type="password" class="form-control" name="password" tabindex="2" required>
                     <input type="checkbox" id="showPassword" onclick="Password()">
                    <div class="invalid-feedback">
                      Saisissez votre mot de passe
                    </div>
                    <script>
        function Password() {
            var passwordField = document.getElementById("password");
            var showPasswordCheckbox = document.getElementById("showPassword");

            if (showPasswordCheckbox.checked) {
                passwordField.type = "text";
            } else {
                passwordField.type = "password";
            }
        }
    </script>
                  </div>
                  <div class="form-group col-6">
                    <label for="password" class="d-block">mot de passe
                    </label>
                    <input id="password1" type="password" class="form-control" name="password1" tabindex="2" required>
                    <input type="checkbox" id="showPassword1" onclick="togglePassword()">
                    <div class="invalid-feedback">
                     Confirmez votre mot de passe
                    </div>
                       <script>
        function togglePassword() {
            var passwordField = document.getElementById("password1");
            var showPasswordCheckbox = document.getElementById("showPassword1");

            if (showPasswordCheckbox.checked) {
                passwordField.type = "text";
            } else {
                passwordField.type = "password";
            }
        }
    </script>
                  </div>
                   </div> 
                    <div class="row">
                    <div class="form-group col-6">
                    <label for="mail" class="d-block">Mail
                    </label>
                    <input id="mail" type="email" class="form-control" name="mail" tabindex="2" required>
                    <div class="invalid-feedback">
                      Saisissez votre email
                    </div>
                  </div>
                    <div class="form-group col-6">
                    <label for="tel" class="d-block">Téléphone
                    </label>
                    <input id="tel" type="text" class="form-control" name="tel" tabindex="2" required>
                    <div class="invalid-feedback">
                      Remplissez votre téléphone
                    </div>
                  </div>
                        <div class='row'>
                  <div class="form-group col-6">
                    <button type="submit" class="btn btn-primary btn-block" name="bouton" tabindex="4">
                      Créer
                    </button>
                  </div>
                            <div class="form-group col-6" >
                    <button type="submit" class="btn btn-secondary btn-block" name="bouton" tabindex="4">
                        <a href="acceuil.jsp" style="color: white"> Annuler</a>
                    </button>
                            </div></div>
                </form>
              </div>
            </div></div>
            <div class="mt-2 text-muted text-center">
               <a href="login.jsp">Vous avez déjà un compte?</a>
            </div>
            
          </div>
        </div>     
    </section>
  </div>

  <script src="../dist/modules/jquery.min.js"></script>
  <script src="../dist/modules/popper.js"></script>
  <script src="../dist/modules/tooltip.js"></script>
  <script src="../dist/modules/bootstrap/js/bootstrap.min.js"></script>
  <script src="../dist/modules/nicescroll/jquery.nicescroll.min.js"></script>
  <script src="../dist/modules/moment.min.js"></script>
  <script src="../dist/modules/scroll-up-bar/dist/scroll-up-bar.min.js"></script>
  <script src="../dist/js/sa-functions.js"></script>
  <script src="../../bootstrap/js/bootstrap.js" type="text/javascript"></script>
  <script src="../../bootstrap/js/bootstrap.min.js" type="text/javascript"></script>
  <script src="../dist/js/scripts.js"></script>
  <script src="../dist/js/custom.js"></script>
  <script src="../dist/js/demo.js"></script>
</body>
</html>
