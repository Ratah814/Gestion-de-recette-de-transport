<%-- 
    Document   : modifierVoyage
    Created on : 1 mai 2024, 18:24:18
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
                String requete1 = "UPDATE `voyage` SET `date_voyage`=?,`lieu_voyage`=?,`matricule`=?,`num_transport`=? WHERE code_voyage=?";
                                
                String code_voyage;
                code_voyage = request.getParameter("code_voyage");
                String lieu_voyage;
                lieu_voyage = request.getParameter("lieu_voyage");
                String num_transport;
                num_transport = request.getParameter("num_transport");
                String matricule;
                matricule = request.getParameter("matricule");
                String date_voyage = request.getParameter("date_voyage");
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                pst.setString(1,date_voyage);
                pst.setString(2,lieu_voyage);
                pst.setString(3,matricule);
                pst.setString(4,num_transport);
                pst.setString(5,code_voyage);
                pst.executeUpdate();          
%>
                    <script>
                         alert("modification réussi");
                         window.location.href="http://localhost:8080/projetJsp/ihm/projet/voyage.jsp";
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
                <li><a href="rapport1.jsp"><i class="ion ion-ios-circle-outline"></i>Paiements par type de transport</a></li>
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
          
            <h1 class="section-header col-4 p-1" style="margin-left: 200px">
            <div>Modification d'un voyage</div>
          </h1>
            <div class="add-product">
              <div class="card-body">
                <form method="POST" action="#" class="needs-validation" novalidate="">
                  <%
            String matricule = request.getParameter("matricule");
            String num_transport = request.getParameter("num_transport");
                Connection con; 
                PreparedStatement pst;
                ResultSet rs;
                String requete = "SELECT * FROM voyage where code_voyage=?";
                String code_voyage = request.getParameter("code_voyage");
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete);
                pst.setString(1, code_voyage);            
                rs = pst.executeQuery();
                while(rs.next()){
         
            %>  
                   
            <div class="row">  
                  <div class="form-group col-6">
                    <label for="date_voyage">date voyage</label>
                    <input id="date_voyage" type="date" class="form-control" name="date_voyage" tabindex="1" value="<%=rs.getString("date_voyage")%>" required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir le date! 
                    </div>
                  </div>
                    <div class="form-group col-6">
                    <label for="lieu_voyage">Lieu voyage</label>
                    <input id="lieu_voyage" type="text" class="form-control" name="lieu_voyage" tabindex="1" value="<%=rs.getString("lieu_voyage")%>" required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir le lieu! 
                    </div>
                  </div></div> 
                    <div class="row">
                      <div class="form-group col-6">
                    <label for="matricule" class="d-block">Matricule 
                    </label>
                    <select id="matricule" type="text" class="form-control" name="matricule" tabindex="2"  required>
                        <option value="<%=rs.getString("matricule")%>"><%=rs.getString("matricule")%></option>
                    <%
            
                
                PreparedStatement statement;
               ResultSet res;
                String requete2 = "select matricule from client";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                Statement st = con.prepareStatement(requete2);
                
                res = st.executeQuery(requete2);
                while(res.next()){
                  
                
                         
            %>
            <option value="<%=res.getString("matricule")%>"><%=res.getString("matricule")%></option>
                  <%
                 }
             %>
             </select>
                    <div class="invalid-feedback">
                      
                    </div>
                  </div>
     
                  <div class="form-group col-6">
                    <label for="num_transport" class="d-block">N° transport
                    </label>
                    <select id="num_transport" type="text" class="form-control" name="num_transport" tabindex="2" required>
                        <option value="<%=rs.getString("num_transport")%>"><%=rs.getString("num_transport")%></option>
                    <%
            
                Connection conn; 
                PreparedStatement pt;
                ResultSet resu;
                String requete3 = "SELECT num_transport FROM transport";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pt = con.prepareStatement(requete3);
                
                resu = pt.executeQuery(requete3);
                while(resu.next()){
                  
                
                         
            %>
            <option value="<%=resu.getString("num_transport")%>"><%=resu.getString("num_transport")%></option>
                  <%
                 }
             %>
             </select>
             
                    <div class="invalid-feedback">
                     
                    </div>
                  </div>
                     
                    
        <%
                 }
             %>
                   </div>  <div class="row">
                  <div class="form-group col-6">
                    <button type="submit" class="btn btn-primary btn-block p-1" name="bouton" tabindex="4">
                      Enregistrer
                    </button>
                  </div>
                    <div class="form-group col-6">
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
