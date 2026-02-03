<%-- 
    Document   : modifierPayement
    Created on : 4 mai 2024, 13:19:28
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>

 <%
                
                Connection con; 
                PreparedStatement pst;
                ResultSet res;
                 if (request.getParameter("bouton") != null) {
                 String id = request.getParameter("id");
                String code_payement;
                code_payement = request.getParameter("code_payement");
               String date = request.getParameter("date_payement");
                String matricule;
                matricule = request.getParameter("matricule");
                String num_billet;
                num_billet = request.getParameter("num_billet");
               
                String montant_paye;
                montant_paye = request.getParameter("montant_paye");
                double prix;
    
                String prixBilletQuery = "SELECT reste as Reste,montant_paye as montant FROM payement WHERE id = ?";
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(prixBilletQuery);
                pst.setString(1, id);
                //pst.setDouble(2,prix);
                res = pst.executeQuery();
                 while (res.next()) {
                    double Reste = res.getDouble("Reste");
                    double montant = res.getDouble("montant");
                

                     double montant_payes = montant + Double.parseDouble(montant_paye);
                double reste = Reste - Double.parseDouble(montant_paye);


    
                 String requete1 = "UPDATE payement SET code_payement=?,matricule=?,montant_paye=?,reste=?,num_billet=?,date_payement=? WHERE id=?";
                pst = con.prepareStatement(requete1);
                pst.setString(1, code_payement);
                pst.setString(2, matricule);
                pst.setDouble(3, montant_payes);
                pst.setDouble(4, reste);
                pst.setString(5, num_billet);
                pst.setString(6, date);
                pst.setString(7, id);
                pst.executeUpdate();
}
    
    %>
    <script>
        alert("modification réussi");
        window.location.href = "http://localhost:8080/projetJsp/ihm/projet/payement.jsp";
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
          
            <h1 class="section-header p-2 col-5" style="margin-left: 200px">
            <div>Modification d'un paiement</div>
          </h1>
            <div class="add-product">
              <div class="card-body">
                <form method="POST" action="#" class="needs-validation" novalidate="">
                  <%
            
                Connection conn; 
                PreparedStatement pt;
                ResultSet rs;
                String requete = "SELECT * FROM payement WHERE id=?";
                String id = request.getParameter("id");
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pt = conn.prepareStatement(requete);
                pt.setString(1, id);            
                rs = pt.executeQuery();
                while(rs.next()){
         
            %>  
                    <div class="row">
                        <div class="form-group col-4">
                    <label for="code_payement">Code paiement</label>
                    <input id="code_payement" type="text" class="form-control" name="code_payement" tabindex="1" value="<%=rs.getString("code_payement")%>" placeholder="code paiement..." required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir votre code paiement! 
                    </div>
                  </div>
                  <div class="form-group col-4">
                    <label for="matricule">Matricule</label>
                    <select id="matricule" type="text" class="form-control" name="matricule" tabindex="1" required autofocus>
                       <option value="<%=rs.getString("matricule")%>"><%=rs.getString("matricule")%></option> 
                        <%
            
                
                String requete2 = "select matricule from voyage";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                 pst = con.prepareStatement(requete2);
                
                res = pst.executeQuery(requete2);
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
                      <div class="form-group col-4">
                    <label for="montant_paye" class="d-block">Montant payé
                    </label>
                    <input id="montant_paye" type="text" class="form-control" name="montant_paye" value="<%=rs.getString("montant_paye")%>" placeholder="montant..." tabindex="2" required>
                    <div class="invalid-feedback">
                      Saisissez votre montant
                    </div>
                  </div>
                    </div>
                   <div class="row">
                  <div class="form-group col-6">
                    <label for="num_billet" class="d-block">N° billet
                    </label>
                    <select id="num_billet" type="text" class="form-control" name="num_billet" tabindex="2"  required>
                        <option value="<%=rs.getString("num_billet")%>"><%=rs.getString("num_billet")%></option>
                        <%
            
               
                String sql = "select num_billet from billet";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                 pst = con.prepareStatement(sql);
                
                res = pst.executeQuery(sql);
                while(res.next()){
                  
                
                         
            %>
            <option value="<%=res.getString("num_billet")%>"><%=res.getString("num_billet")%></option>
                  <%
                 }
             %>
             </select>
                    <div class="invalid-feedback">
                     
                    </div>
                  </div>
                       <div class="form-group col-6">
                    <label for="date_payement" class="d-block">Date
                    </label>
                    <input id="date_payement" type="date" class="form-control" name="date_payement" tabindex="2" value="<%=rs.getString("date_payement")%>" placeholder="date..."  required>
                    <div class="invalid-feedback">
                      Saisissez votre date
                    </div>
                  </div>
                   </div>
             <div>
                     <%
            String a = request.getParameter("num_billet");
               //String num_billet=request.getParameter("num_billet");
                String sql1 = "select prix from billet where num_billet = '"+a+"'";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                 pst = con.prepareStatement(sql1);
                
                res = pst.executeQuery(sql1);
                while(res.next()){
                         
            %>
                 <p>Le prix de billet que vous devez payé est <%=res.getString("prix")%></p>
                 <%
                     }
                     %>
             </div>
               <%
                 }
             %>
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





