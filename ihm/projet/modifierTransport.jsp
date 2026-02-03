<%-- 
    Document   : modifierTransport
    Created on : 13 mai 2024, 16:41:18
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
                String requete1 = "UPDATE `transport` SET `nom_transport`=?,`design_transport`=? WHERE num_transport=?";
                                
                String num_transport;
                num_transport = request.getParameter("num_transport");
                String nom_transport;
                nom_transport = request.getParameter("nom_transport");
                String design_transport;
                design_transport = request.getParameter("design_transport");
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
               
                pst.setString(1,nom_transport);
                pst.setString(2,design_transport);
                pst.setString(3,num_transport);
                
                pst.executeUpdate();          
%>
                    <script>
                         alert("modification réussi");
                        window.location.href="http://localhost:8080/projetJsp/ihm/projet/transport.jsp";
                        
                    </script>
               <%
                }
                   
        %>

<%
            
                Connection con; 
                PreparedStatement pst;
                ResultSet res;
                String requete = "SELECT * FROM `transport` WHERE num_transport=?";
                String num_transport = request.getParameter("num_transport");
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete);
                pst.setString(1, num_transport);            
                res = pst.executeQuery();
                while(res.next()){
         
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
          
            <h4 class="section-header col-6 p-2" style="text-align: center;margin-left: 200px">
            Modification d' un transport
          </h4>
            <div class="add-product">
              <div class="card-body">
                
<form method="POST" action="#" class="needs-validation" novalidate="">
       <div class="form-group ">
                    <label for="login">Type</label>
                    <input id="nom_transport" type="text" class="form-control" name="nom_transport" tabindex="1" placeholder="nom..." value="<%=res.getString("nom_transport")%>"required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir type.
                    </div>
                  </div>
                      <div class="form-group ">
                    <label for="design_transport" class="d-block">Description
                    </label>
                    <input id="design_transport" type="text" class="form-control" name="design_transport" tabindex="2" placeholder="description..." value="<%=res.getString("design_transport")%>" required>
                    <div class="invalid-feedback">
                      Saisissez le description
                    </div>
                  </div>
                 
            <%
                }
            %>   

                                            </div>  
                    <div class="row">
                  <div class="form-group col-6">
                    <button type="submit" class="btn btn-primary btn-block p-1" name="bouton" tabindex="4">
                      Enregistrer
                    </button>
                  </div>
                    <div class="form-group col-4">
                    <button type="reset" class="btn btn-secondary btn-block p-1" name="bouton" tabindex="4">
                        <a href="billet.jsp">Annuler</a> 
                    </button>
                  </div></div>
                </form>
              </div>
           
            
            
          </div>
        
      </div>
    </section>          </div>
                  </div>
                </div>
             
            
      
      
    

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
                   
                 