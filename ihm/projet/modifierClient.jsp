<%-- 
    Document   : modifierClient
    Created on : 1 mai 2024, 16:05:34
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
                String requete1 = "UPDATE `client` SET `nom_client`=?,`prenom_client`=?,`cin`=?,`adresse`=?,`mail`=?,`tel`=? WHERE matricule=?";
                                
                String matricule;
                matricule = request.getParameter("matricule");
                String nom_client;
                nom_client = request.getParameter("nom_client");
                String prenom_client;
                prenom_client = request.getParameter("prenom_client");
                String cin;
                cin = request.getParameter("cin");
                String adresse;
                adresse = request.getParameter("adresse");
                String mail;
                mail = request.getParameter("mail");
                String tel;
                tel = request.getParameter("tel");
 
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
               
                pst.setString(1,nom_client);
                pst.setString(2,prenom_client);
                pst.setString(3,cin);
                pst.setString(4,adresse);
                pst.setString(5,mail);
                pst.setString(6,tel);
                  pst.setString(7,matricule);
                pst.executeUpdate();          
%>
                    <script>
                        alert("modification réussi");
                        window.location.href="http://localhost:8080/projetJsp/ihm/projet/gestionRecette.jsp";
                         
                    </script>
               <%
                }
                   
        %>

<!DOCTYPE html>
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

<body>
<div id="app">
<div class="main-wrapper">
      <div class="navbar-bg" style="height: 60px; margin-bottom:10px; "></div>
      <nav class="navbar navbar-expand-lg main-navbar">
        <form class="form-inline mr-auto">
          <ul class="navbar-nav mr-3">
            <li><a href="#" data-toggle="sidebar" class="nav-link nav-link-lg"><i class="ion ion-navicon-round"></i></a></li>
            <li><a href="#" data-toggle="search" class="nav-link nav-link-lg d-sm-none"><i class="ion ion-search"></i></a></li>
          </ul>
          <ul class="navbar-nav">
              <li>
                  <h3 style="color: white;padding-left: 100px;" >
                GESTION DE RECETTE DE TRANSPORT
              </h3>
           </li>
          </ul>
        </form>
        <ul class="navbar-nav navbar-right">
          
            <li class="dropdown"><a href="#" data-toggle="dropdown" class="nav-link dropdown-toggle nav-link-lg" data-toggle="tooltip" title="se deconnecter">
            <i class="ion ion-android-person d-lg-none"></i>
            <div class="d-sm-none d-lg-inline-block"></div></a>
            <div class="dropdown-menu dropdown-menu-right">
              <a href="acceuil.jsp" class="dropdown-item has-icon">
                <i class="ion ion-log-out"></i> se déconnecter
              </a>
            </div>
          </li>
        </ul>
      </nav>
      <div class="main-sidebar">
        <aside id="sidebar-wrapper">
          
          <ul class="sidebar-menu">
            <li class="menu-header">Tableau de board</li>
            <li>
              <a href="histogramme.jsp"><i class="ion ion-speedometer"></i><span>Tableau de board</span></a>
            </li>

            <li class="menu-header">Composants</li>
            <li>
                <a href="gestionRecette.jsp"><img src="../dist/img/user_groups_16px.png" alt=""/><span style="margin-left:35px">Clients</span></a>
            </li>
            <li>
              <a href="voyage.jsp"><img src="../dist/img/traveler_24px.png" alt=""/><span style="margin-left:30px">Voyages</span></a>
            </li>
            <li>
              <a href="transport.jsp"><img src="../dist/img/transportation_16px.png" alt=""/><span style="margin-left:38px">Transports</span></a>
            </li>
            <li>
              <a href="payement.jsp"><img src="../dist/img/card_payment_24px.png" alt=""/><span style="margin-left:36px">Paiements</span></a>
            </li>
            <li>
              <a href="billet.jsp"><img src="../dist/img/boarding_pass_24px.png" alt=""/><span style="margin-left:36px">Billets</span></a>
            </li>
 <li>
              <a href="#" class="has-dropdown"><img src="../dist/img/file_24px.png" alt=""/><span style="margin-left:35px">Rapports</span></a>
             <ul class="menu-dropdown">
                <li><a href="rapport1.jsp"><i class="ion ion-ios-circle-outline"></i> Paiements par type de transport</a></li>
                <li><a href="rapport2.jsp"><i class="ion ion-ios-circle-outline"></i>Paiements par mois </a></li>
                <li><a href="rapport3.jsp"><i class="ion ion-ios-circle-outline"></i>Paiements par semaine </a></li>
                <li><a href="rapport4.jsp"><i class="ion ion-ios-circle-outline"></i>Destination populaire </a></li>
              </ul>
            </li>
           
        </aside>
      </div>
      <div class="main-content">
        <section class="section">
          
      <div class="container mt-2">
        <div class="row">
          
            <h1 class="section-header col-4 p-2" style="margin-left: 200px">
            <div>Modification d'un client</div>
          </h1>
            <div class="add-product">
              <div class="card-body">
                
<form method="POST" action="#" class="needs-validation" novalidate="">
                    
        <%
            
                Connection con; 
                PreparedStatement pst;
                ResultSet res;
                String requete = "SELECT * FROM `client` WHERE matricule=?";
                String matricule = request.getParameter("matricule");
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete);
                pst.setString(1, matricule);            
                res = pst.executeQuery();
                while(res.next()){
         
            %>
                    <div class="row">
                  <div class="form-group col-4">
                    <label for="login">Nom</label>
                    <input id="nom_client" type="text" class="form-control" name="nom_client" tabindex="1" placeholder="nom..." value="<%=res.getString("nom_client")%>"required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir votre nom 
                    </div>
                  </div>
                      <div class="form-group col-4">
                    <label for="prenom_client" class="d-block">Prenom
                    </label>
                    <input id="prenom_client" type="text" class="form-control" name="prenom_client" tabindex="2" placeholder="prenom..." value="<%=res.getString("prenom_client")%>" required>
                    <div class="invalid-feedback">
                      Saisissez votre prenom
                    </div>
                  </div>
                    
                   
                  <div class="form-group col-4">
                    <label for="cin" class="d-block">CIN
                    </label>
                    <input id="cin" type="number" class="form-control" name="cin" tabindex="2" placeholder="cin..." value="<%=res.getString("cin")%>" required onchange="validation(this)">
                    <div class="invalid-feedback">
                     Le numero CIN doit comporte 12 chiffres veuiillez remplir le CIN.
                    </div>
                  </div></div>
                    <div class="row">
                       <div class="form-group col-4">
                    <label for="adresse" class="d-block">Adresse
                    </label>
                    <input id="adresse" type="text" class="form-control" name="adresse" tabindex="2" placeholder="adresse..." value="<%=res.getString("adresse")%>" required>
                    <div class="invalid-feedback">
                      Saisissez votre adresse
                    </div>
                  </div>
                   
                    
                    <div class="form-group col-4">
                    <label for="mail" class="d-block">Mail
                    </label>
                    <input id="mail" type="email" class="form-control" name="mail" tabindex="2" placeholder="mail..." value="<%=res.getString("mail")%>" required>
                    <div class="invalid-feedback">
                      Saisissez votre adresse email!
                    </div>
                  </div>
                    
                    <div class="form-group col-4">
                    <label for="tel" class="d-block">Téléphone
                    </label>
                    <input id="tel" type="text" class="form-control" name="tel" tabindex="2" placeholder="téléphone..." value="<%=res.getString("tel")%>" required onchange="telephone(this)">
                    <div class="invalid-feedback">
                      Le numero telephone doit comporte 10 chiffres veuiillez remplir le téléphone.
                    </div>
                  </div>
            <%
                }
            %>
                    </div>  <br><br>
                <div class="row">
                  <div class="form-group col-4">
                    <button type="submit" class="btn btn-primary btn-block p-1" name="bouton" tabindex="4">
                      Enregistrer
                    </button>
                  </div>
                    <div class="form-group col-4">
                    <button type="reset" class="btn btn-secondary btn-block p-1" name="bouton" tabindex="4">
                      Annuler
                    </button>
                  </div></div>
                </form>
              </div>
           
            
            <div class="simple-footer">
              
            </div>
          </div>
        
      </div>
    </section>          </div>
                  </div>
                </div>
             
            
      
      <
    </div>
  </div>
<script> 
    function validation(input) { 
    var cinValue = input.value;
    if(cinValue.length !== 12){
        input.setCustomValidity("Le CIN doit comporter 12 chiffre.");
    }else{
        input.setCustomValidity("");
    }
}
 
</script>
<script> 
    function telephone(input) { 
    var telValue = input.value;
    if(telValue.length !== 10){
        input.setCustomValidity("Le n° telephone doit comporter 10 chiffre.");
    }else{
        input.setCustomValidity("");
    }
}
 
</script>
  <script src="../dist/modules/jquery.min.js"></script>
  <script src="../dist/modules/popper.js"></script>
  <script src="../dist/modules/tooltip.js"></script>
  <script src="../dist/modules/bootstrap/js/bootstrap.min.js"></script>
  <script src="../dist/modules/nicescroll/jquery.nicescroll.min.js"></script>
  <script src="../dist/modules/scroll-up-bar/dist/scroll-up-bar.min.js"></script>
  <script src="../dist/js/sa-functions.js"></script>
  
  <script src="../dist/js/scripts.js"></script>
  <script src="../dist/js/custom.js"></script>
  <script src="../dist/js/demo.js"></script>
</body>
</html>    
