<%-- 
    Document   : voyage
    Created on : 1 mai 2024, 15:28:24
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
          
            <li class="dropdown"><a href="#" data-toggle="dropdown" class="nav-link dropdown-toggle nav-link-lg" data-toggle="tooltip" title="se déconnecter">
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
                          <input type="text" class="form-control" placeholder="Recherche" name="keyword">
                          <div class="input-group-btn">
                              <button class="btn btn-secondary" name="keyword"><i class="ion ion-search"></i></button>
                          </div>
                        </div>
                      </form>
                    </div>
                   
            <div class="row">
            <div class="add-product">
                <button onclick="document.getElementById('id01').style.display='block'" class="btn btn-success"><img src="../dist/img/plus_16px.png" alt=""/>Ajout</a></button>
                <div id="id01" class="modal">
  
  <form class="modal-content animate "  action="ajoutVoyage.jsp" method="post" >
    <div class="imgcontainer">
      <span onclick="document.getElementById('id01').style.display='none'" class="close" title="Close Modal">&times;</span>
     <h3>Ajout voyage</h3>
    </div>
      <div class="add-product">
              <div class="card-body card-center">
                <form method="POST" action="#" class="needs-validation" novalidate="">
                    
                    <div class="row">
                        <div class="form-group col-4">
                    <label for="code_voyage">Code voyage</label>
                    <input id="code_voyage" type="text" class="form-control" name="code_voyage" tabindex="1" placeholder="code voyage..." required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir le code voyage! 
                    </div>
                  </div>
                  <div class="form-group col-4">
                    <label for="date_voyage">date voyage</label>
                    <input id="date_voyage" type="date" class="form-control" name="date_voyage" tabindex="1" placeholder="date..." required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir le date! 
                    </div>
                  </div>
                        <div class="form-group col-4">
                    <label for="lieu_voyage">lieu voyage</label>
                    <input id="lieu_voyage" type="text" class="form-control" name="lieu_voyage" tabindex="1" required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir le lieu! 
                    </div>
                  </div></div>
                    <div class="row">
                      <div class="form-group col-6">
                    <label for="matricule" class="d-block">Matricule 
                    </label>
                    <select id="matricule" type="text" class="form-control" name="matricule" tabindex="2" required>
                    <%
            
                Connection con; 
               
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
                    <%
            
                Connection conn; 
                PreparedStatement pst;
                ResultSet resu;
                String requete1 = "SELECT num_transport FROM transport";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                
                resu = pst.executeQuery(requete1);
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
                   </div> 
                    <div class="row">
                  <div class="form-group col-4">
                    <button type="submit" class="btn btn-primary btn-block p-1" name="bouton" tabindex="4">
                      Enregistrer
                    </button>
                  </div>
                    <div class="form-group col-4">
                    <div class="container" style="background-color:#f1f1f1 ; width:100%">
                    <button type="reset" class="btn btn-secondary btn-block p-1" onclick="document.getElementById('id01').style.display='none'" class="cancelbtn">Annuler</button>
     
                  </div></div>
                </form>
              </div>
           

    
    </div>
  </form>
</div>

<script>
// Get the modal
var modal = document.getElementById('id01');

// When the user clicks anywhere outside of the modal, close it
window.onclick = function(event) {
    if (event.target == modal) {
        modal.style.display = "none";
    }
}
</script>
            </div>
            <h4 style="padding-left: 200px;">
            Liste de voyages
          </h4>
            </div>
                  </div>
                  <div class="card-body">
                    <div class="table-responsive" style="overflow: auto;height: 280px;">
                      <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>code voyage</th>
                            <th>Lieu voyage</th>
                            <th>date voyage</th>
                             <th>Matricule</th>
                              <th>N° transport</th>
                           <th>Action</th>
                        </tr> 
        <%
    String keyword = request.getParameter("keyword");
    
    PreparedStatement statement = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
        
        // Utilisation d'une requête paramétrée pour éviter les injections SQL
        String query = "SELECT * FROM voyage WHERE code_voyage LIKE ? or lieu_voyage LIKE ? or num_transport LIKE ? or matricule LIKE ?";
        statement = con.prepareStatement(query);
        statement.setString(1, "%" + keyword + "%");
        statement.setString(2, "%" + keyword + "%");
        statement.setString(3, "%" + keyword + "%");
        statement.setString(4, "%" + keyword + "%");

        rs = statement.executeQuery();
        
            String requete;
                if(keyword != null && ! keyword.isEmpty()){
                requete = "SELECT * FROM  voyage WHERE code_voyage LIKE ? or lieu_voyage LIKE ? or num_transport LIKE ? or matricule LIKE ?";
            }else{
                requete = "select * from voyage";
            }
               
                
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                statement = con.prepareStatement(requete);
                if(keyword != null && ! keyword.isEmpty()){
                statement.setString(1, "%" + keyword + "%");
                statement.setString(2, "%" + keyword + "%");
                statement.setString(3, "%" + keyword + "%");
                statement.setString(4, "%" + keyword + "%");
                }
                rs = statement.executeQuery();
                while(rs.next()){
                    String code_voyage = rs.getString("code_voyage");
                
                         
            %>
        
                        <tr>
                            <td><%=rs.getString("code_voyage")%></td>
                            <td><%=rs.getString("lieu_voyage")%></td>
                            <td><%=rs.getString("date_voyage")%></td>
                            <td><%=rs.getString("matricule")%></td>
                            <td><%=rs.getString("num_transport")%></td>
                            <td>
                            <label id="bouton" name="bouton"><a data-toggle="tooltip" title="Modifier"  href="modifierVoyage.jsp?code_voyage=<%=code_voyage%>"><img src="../dist/img/ed1.png" alt=""/></a></button>
                            <label onclick="openModal('<%=code_voyage%>')" id="bouton" name="bouton"><a data-toggle="tooltip" title="Supprimer"><img src="../dist/img/dele.png" alt=""/></a></label>						
                            <div id="myModal<%=code_voyage%>" class="modal"> 
                                <div class="modal-content"> 
                                    <span class="close" onclick="closeModal()" >&times;</span>
                                    <p>Voulez-vous vraiment supprimer ce billet ?</p>
                                    <form action="" method="post">
                                         
                                        <button type="submit" class="btn btn-success p-1" id="bouton" name="bouton"><a href="supprimerVoyage.jsp?code_voyage=<%=code_voyage%>">Oui</a></button>
                                        <button type="submit" class="btn btn-secondary p-1" id="bouton" name="bouton"><a href="voyage.jsp">Non</a></button></form>
                                </div>
                            </div>
        </td>
        </tr>
                <script> 
    function openModal(code_voyage) { 
    document.getElementById("myModal"+code_voyage).style.display = "block"; }
// Fonction pour fermer la boîte modale 
    function closeModal(code_voyage) { document.getElementById("myModal"+code_voyage).style.display = "none"; } 
</script>    </tr>
            <%
                }
                   
    %>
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
            if (rs != null) rs.close();
            if (statement != null) statement.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>

<style> /* Styles pour la boîte modale */ 
      .modal { 
          display: none; /* Masquer par défaut */ 
          position: fixed;
          z-index: 1;
          left: 0;
          top: 0;
          width: 100%;
          height: 100%;
          overflow: auto;
          background-color: rgba(0, 0, 0, 0.4); }
      .modal-content {
          background-color: #fefefe;
          margin: 15% auto;
          padding: 20px;
          border: 1px solid #888;
          width: 80%;
          max-width: 400px;
          text-align: center; }
      .close {
          color: #aaa;
          float: right;
          font-size: 28px;
          font-weight: bold; }
      .close:hover, .close:focus { 
          color: black; 
          text-decoration: none;
          cursor: pointer; }
    </style>