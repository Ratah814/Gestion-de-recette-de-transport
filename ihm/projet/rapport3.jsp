<%-- 
    Document   : rapport3
    Created on : 8 mai 2024, 08:53:29
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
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
      <div class="navbar-bg"  style="height: 60px; margin-bottom:10px; "></div>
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
          
            <div class="row mt-2">
              <div class="col-12">
                <div class="card">
                  <div class="card-header">
                    <div class="float-right">
                      <form>
                        <div class="input-group">
                            <input type="date" class="form-control" placeholder="Recherche" name="keyword">
                            
                          <div class="input-group-btn">
                              <button class="btn btn-secondary" name="keyword"><i class="ion ion-search"></i></button>
                          </div>
                        </div>
                      </form>
                    </div>
                    <h4>rapport de paiement par semaine</h4>
                  </div>
                  <div class="card-body">
                    <div class="table-responsive" style="overflow: auto;height: 280px;">
                      <table class="table table-striped">
                                          <thead>
                       <tr>
                           <th style="font-size: small">Matricule</th>
                            <th style="font-size: small">Client</th>
                             <th style="font-size: small">N° transport</th>
                              <th style="font-size: small">Type transport</th>
                              <th style="font-size: small">date paiement</th>
                              <th style="font-size: small">Date voyage</th>
                              <th style="font-size: small">N° billet</th>
                               <th style="font-size: small">prix billet</th>
                                <th style="font-size: small">montant payé</th>
                             <th style="font-size: small">Reste</th>
                        </tr> 
        <% 
       
    String keyword = request.getParameter("keyword");
    Connection con = null;
    PreparedStatement statement = null;
    ResultSet resultSet = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
        
        // Utilisation d'une requête paramétrée pour éviter les injections SQL
        
             ResultSet rs;
            String requete;
                if(keyword != null && ! keyword.isEmpty()){
                requete = "select c.matricule,c.nom_client,t.num_transport,t.nom_transport,p.date_payement,v.date_voyage,p.num_billet,b.prix,p.montant_paye,p.reste from billet as b,payement as p,client as c,voyage as v,transport as t where c.matricule=v.matricule and c.matricule=p.matricule and b.num_billet=p.num_billet and v.num_transport=t.num_transport and week(p.date_payement) = week(?)";
            }else{
                requete = "select c.matricule,c.nom_client,t.num_transport,t.nom_transport,p.date_payement,v.date_voyage,p.num_billet,b.prix,p.montant_paye,p.reste from billet as b,payement as p,client as c,voyage as v,transport as t where c.matricule=v.matricule and c.matricule=p.matricule and b.num_billet=p.num_billet and v.num_transport=t.num_transport";
            }
               
                
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                statement = con.prepareStatement(requete);
                if(keyword != null && ! keyword.isEmpty()){
                statement.setString(1, keyword);
            
                }
            
                rs = statement.executeQuery();
                
                while(rs.next()){
                    
                    double reste = rs.getDouble("reste");
                if(reste<=0){
                // String paye;
                 
            }
                         
            %>
        
                        <tr>
                            
                            <td><%=rs.getString("matricule")%></td>
                            <td><%=rs.getString("nom_client")%></td>
                            <td><%=rs.getString("num_transport")%></td>
                            <td><%=rs.getString("nom_transport")%></td>
                            <td><%=rs.getString("date_payement")%></td>
                            <td><%=rs.getString("date_voyage")%></td>
                            <td><%=rs.getString("num_billet")%></td>
                            <td><%=rs.getString("prix")%></td>
                            <td><%=rs.getString("montant_paye")%></td>
                             <td><%=rs.getString("reste")%></td>
                        </tr>
            <%
                }
                   
    %>
       
     
                    </thead>
                      </table>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </section>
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
<%
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (resultSet != null) resultSet.close();
            if (statement != null) statement.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>



