<%-- 
    Document   : gestionRecette
    Created on : 1 mai 2024, 12:04:03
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
  
  <form class="modal-content animate "  action="ajoutClient.jsp" method="post" >
    <div class="imgcontainer">
      <span onclick="document.getElementById('id01').style.display='none'" class="close" title="Close Modal">&times;</span>
     <h3>Ajout client</h3>
    </div>
      <div class="add-product">
              <div class="card-body card-center">
                <form method="POST" action="#" class="needs-validation" novalidate="">
                    
                    <div class="row">
                        <div class="form-group col-4">
                    <label for="matricule">Matricule</label>
                    <input id="matricule" type="text" class="form-control" name="matricule" tabindex="1" placeholder="matricule..." required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir votre matricule! 
                    </div>
                  </div>
                  <div class="form-group col-4">
                    <label for="nom_client">Nom</label>
                    <input id="nom_client" type="text" class="form-control" name="nom_client" tabindex="1" placeholder="nom..." required autofocus>
                    <div class="invalid-feedback">
                      Veuillez remplir votre nom 
                    </div>
                  </div>
                      <div class="form-group col-4">
                    <label for="prenom_client" class="d-block">Prenom
                    </label>
                    <input id="prenom_client" type="text" class="form-control" name="prenom_client" tabindex="2" placeholder="prenom..." required>
                    <div class="invalid-feedback">
                      Saisissez votre prenom
                    </div>
                  </div>
                    </div>
                   <div class="row">
                  <div class="form-group col-6">
                    <label for="cin" class="d-block">CIN
                    </label>
                    <input id="cin" type="number" class="form-control" name="cin" tabindex="2" placeholder="cin..."  required onchange="validation(this)">
                    <div class="invalid-feedback">
                     Le Cin doit comporter 12 chiffres,veulliez remplir votre CIN!
                    </div>
                  </div>
                       <div class="form-group col-6">
                    <label for="adresse" class="d-block">Adresse
                    </label>
                    <input id="adresse" type="text" class="form-control" name="adresse" tabindex="2" placeholder="adresse..."  required>
                    <div class="invalid-feedback">
                      Saisissez votre adresse
                    </div>
                  </div>
                   </div>
                    <div class="row">
                    <div class="form-group col-6">
                    <label for="mail" class="d-block">Mail
                    </label>
                    <input id="mail" type="email" class="form-control" name="mail" tabindex="2" placeholder="mail..." required>
                    <div class="invalid-feedback">
                      Saisissez votre adresse email!
                    </div>
                  </div>
                    <div class="form-group col-6">
                    <label for="tel" class="d-block">Téléphone
                    </label>
                    <input id="tel" type="text" class="form-control" name="tel" tabindex="2" placeholder="téléphone..."  required onchange="telephone(this)">
                    <div class="invalid-feedback">
                      Le numero telephone doit comporte 10 chiffres veuiillez remplir le téléphone.
                    </div>
                  </div></div>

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
            Liste de clients
          </h4>
            </div>
                  </div>
                  <div class="card-body">
                    <div class="table-responsive" style="overflow: auto;height: 280px; width: 785px;">
                      <table class="table table-striped">
                                          <thead>
                        <tr>
                            <th>Matricule</th>
                            <th>Nom</th>
                            <th>Prenom</th>
                            <th>CIN</th>
                            <th>Adresse</th>
                            <th>Mail</th>
                            <th>Tél</th>
                           <th>Action</th>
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
        String query = "SELECT * FROM client WHERE matricule LIKE ? or nom_client LIKE ? or prenom_client LIKE ? or cin LIKE ? or adresse LIKE ? or mail LIKE ? or tel LIKE ?";
        statement = con.prepareStatement(query);
        statement.setString(1, "%" + keyword + "%");
        statement.setString(2, "%" + keyword + "%");
        statement.setString(3, "%" + keyword + "%");
        statement.setString(4, "%" + keyword + "%");
        statement.setString(5, "%" + keyword + "%");
        statement.setString(6, "%" + keyword + "%");
        statement.setString(7, "%" + keyword + "%");

        resultSet = statement.executeQuery();
             ResultSet res;
            String requete;
                if(keyword != null && ! keyword.isEmpty()){
                requete = "SELECT * FROM client WHERE matricule LIKE ? or nom_client LIKE ? or prenom_client LIKE ? or cin LIKE ? or adresse LIKE ? or mail LIKE ? or tel LIKE ?";
            }else{
                requete = "select * from client";
            }
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                statement = con.prepareStatement(requete);
                
                if(keyword != null && ! keyword.isEmpty()){
                statement.setString(1, "%" + keyword + "%");
                statement.setString(2, "%" + keyword + "%");
                statement.setString(3, "%" + keyword + "%");
                statement.setString(4, "%" + keyword + "%");
                statement.setString(5, "%" + keyword + "%");
                statement.setString(6, "%" + keyword + "%");
                statement.setString(7, "%" + keyword + "%");
                }
            
                res = statement.executeQuery();
                while(res.next()){
                    String matricule = res.getString("matricule");
                
                         
            %>
        
                        <tr>
                            <td><%=res.getString("matricule")%></td>
                            <td><%=res.getString("nom_client")%></td>
                            <td><%=res.getString("prenom_client")%></td>
                            <td><%=res.getString("cin")%></td>
                            <td><%=res.getString("adresse")%></td>
                            <td><%=res.getString("mail")%></td>
                            <td><%=res.getString("tel")%></td>
                            
                            <td>
                            <label id="bouton" name="bouton"><a data-toggle="tooltip" title="Modifier"  href="modifierClient.jsp?matricule=<%=matricule%>"><img src="../dist/img/ed1.png" alt=""/></a></label>
                            <label onclick="openModal('<%=matricule%>')" id="bouton" name="bouton"><a data-toggle="tooltip" title="Supprimer"><img src="../dist/img/dele.png" alt=""/></a></label>						
                            <div id="myModal<%=matricule%>" class="modal"> 
                                <div class="modal-content"> 
                                    <span class="close" onclick="closeModal()" >&times;</span>
                                    <p>Voulez-vous vraiment supprimer ce client ?</p>
                                    <form action="" method="post">
                                         
                                        <button type="submit" class="btn btn-success p-1" id="bouton" name="bouton"><a href="supprimerClient.jsp?matricule=<%=matricule%>">Oui</a></button>
                                        <button type="submit" class="btn btn-secondary p-1" id="bouton" name="bouton"><a href="gestionRecette.jsp">Non</a></button></form>
                                </div>
                            </div>
                <script> 
    function openModal(matricule) { 
    document.getElementById("myModal"+matricule).style.display = "block"; }
// Fonction pour fermer la boîte modale 
    function closeModal(matricule) { document.getElementById("myModal"+matricule).style.display = "none"; } 
</script>
   
 <%
   PreparedStatement pstm= con.prepareStatement("SELECT client.nom_client ,client.prenom_client,voyage.lieu_voyage,voyage.date_voyage,transport.num_transport,billet.prix,payement.montant_paye,payement.reste from billet,payement ,client,voyage,transport WHERE (payement.matricule= client.matricule) and (client.matricule=voyage.matricule) and( transport.num_transport=voyage.num_transport) and billet.num_billet=payement.num_billet and client.matricule='"+matricule+"'");
   ResultSet resu= pstm.executeQuery();
   while(resu.next()) {
 %>              
 
<div> 
	<div id="id03<%=matricule%>" class="modal">
		<div class="modal-dialog modal-xs" >
			<div class="modal-content animate m-2 "style="background-color:#ffffff" >
				<div class="modal-header" style="background-color:#ffffff">
					<span onclick="document.getElementById('id03<%=matricule%>').style.display='none'" class="close" title="Close Modal">&times;</span>
					<h3 class="modal-title" style="color:blue;"> Information d'un client</h3>
				</div>
				<div class="modal-body">
					 <h3>nom:<%=resu.getString("nom_client") %></h3>
					 <h3>prenom:<%=resu.getString("prenom_client") %></h3>
					 <h3>Voyage:<%=resu.getString("lieu_voyage") %></h3>
					 <h3>date:<%=resu.getString("date_voyage") %></h3>
					 <h3>Matricule de transport:<%=resu.getString("num_transport") %></h3>
                                         <h3>Prix de billet:<%=resu.getString("prix") %></h3>
					 <h3>Montant payé:<%=resu.getString("montant_paye") %></h3>
					 <h3>reste:<%=resu.getString("reste") %></h3>
				</div>
				<div class="container" style="background-color:#f1f1f1 ; width:100%">
					 <button type="button" onclick="document.getElementById('id03<%=matricule %>').style.display='none'" class="cancelbtn">Cancel</button>
				</div>
			 </div>
		</div>
	</div>

<script>
var modal = document.getElementById('id03'+matricule);
window.onclick = function(event) {
    if (event.target == modal) {
        modal.style.display = "none";
    }
}
</script>
 </div><%
                }
                   
    %>
                            </td>
                            <td>
                                <label id="bouton" name="bouton" onclick="document.getElementById('id03<%=matricule %>').style.display='block'"><a  data-toggle="tooltip" title="info" href="#?matricule=<%=matricule %>" ><span><img src="../dist/img/information_16px.png" alt=""/></span> </a> </label> 
                            </td>
                        </tr>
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
            if (resultSet != null) resultSet.close();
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