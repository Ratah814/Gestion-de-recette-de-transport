<%-- 
    Document   : log
    Created on : 1 mai 2024, 11:09:21
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
     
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
    <section class="section">
      
        <div class="row">
          <div class="col-5 col-sm-8 offset-sm-2 col-md-6 offset-md-3 col-lg-5 offset-lg-3 col-xl-2">
           
             <div class="login-brand">
              
            </div>

            <div class="card card-primary">
              <div class="card-header"><h4>Authentification</h4></div>

              <div class="card-body">
                <form method="POST" action="connexion.jsp" class="needs-validation" novalidate="">
                  <div class="form-group">
                    <label for="login">Administrateur</label>
                    <input id="login" type="text" class="form-control" name="login" tabindex="1" required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir le champ administrateur 
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="password" class="d-block">mot de passe
                      <div class="float-right">
                        <a href="">
                          mot de passe oublier?
                        </a>
                      </div>
                    </label>
                    <input id="password" type="password" class="form-control" name="password" tabindex="2" required>
                    <div class="invalid-feedback">
                      Saisissez votre mot de passe
                    </div>
                  </div>

                  <div class="form-group">
                    <div class="custom-control custom-checkbox">
                              <input type="checkbox" id="showPassword" onclick="togglePassword()"> Afficher le mot de passe
                    </div>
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
                  </div>
                    <div class="row">
                  <div class="form-group col-6">
                    <button type="submit" class="btn btn-primary btn-block" name="bouton" tabindex="4">
                      Connexion
                    </button>
                  </div>
                    <div class="form-group col-6">
                    <button type="submit" class="btn btn-secondary btn-block" name="bouton" tabindex="4">
                        <a href="acceuil.jsp" style="color: white"> Annuler</a>
                    </button>
                            </div></div>
                </form>
              </div>
            </div>
            <div class="mt-2 text-muted text-center">
              Vous avez pas de compte? <a href="signup.jsp">Créer un compte</a>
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
  
  <script src="../dist/js/scripts.js"></script>
  <script src="../dist/js/custom.js"></script>
  <script src="../dist/js/demo.js"></script>
</body>
</html>
