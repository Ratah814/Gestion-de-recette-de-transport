<%-- 
    Document   : histogramme
    Created on : 3 mai 2024, 09:29:21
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
            <h4 class="section-header col-3 p-2" style="text-align: center;margin-left: 300px">
            Histogramme
          </h4>

          <div class="section-body">
            
              <div class="row"> 
              <div class="col-12 col-md-6 col-lg-6">
                <div class="card">
                  <div class="card-header">
                    <h4>Statistique de payement par mois</h4>
                  </div>
                  <div class="card-body">
                    <canvas id="myChart2"></canvas>
                  </div>
                </div>
              </div>
              <div class="col-12 col-md-6 col-lg-6">
                <div class="card">
                  <div class="card-header">
                    <h4>Total de prix de billet, montant payé et reste</h4>
                  </div>
                  <div class="card-body">
                    <canvas id="myChart"></canvas>
                  </div>
                </div>
              </div>
             </div>
              <div class="row">
              <div class="col-12 col-md-6 col-lg-6">
                <div class="card">
                  <div class="card-header">
                    <h4>Statistique de paiements par type detransport</h4>
                  </div>
                  <div class="card-body">
                    <canvas id="myChart4"></canvas>
                  </div>
                </div>
              </div>
              <div class="col-12 col-md-6 col-lg-6">
                <div class="card">
                  <div class="card-header">
                    <h4>visualisation de destination populaire</h4>
                  </div>
                  <div class="card-body">
                    <canvas id="myChart3"></canvas>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </section>
      </div>
      <footer class="main-footer">

        <div class="footer-right"></div>
      </footer>
    </div>
  </div>

  <script src="../dist/modules/jquery.min.js"></script>
  <script src="../dist/modules/popper.js"></script>
  <script src="../dist/modules/tooltip.js"></script>
  <script src="../dist/modules/bootstrap/js/bootstrap.min.js"></script>
  <script src="../dist/modules/nicescroll/jquery.nicescroll.min.js"></script>
  <script src="../dist/modules/scroll-up-bar/dist/scroll-up-bar.min.js"></script>
  <script src="../dist/js/sa-functions.js"></script>
  
  <script src="../dist/modules/chart.min.js"></script>
       <% 
            ArrayList<Double> montant = new ArrayList<>();
              ArrayList<String> mois = new ArrayList<>();
                Connection con; 
                PreparedStatement pst;
                ResultSet rs;
                String requete = "select monthname(date_payement) as mois,sum(montant_paye)as montant from payement GROUP by monthname(date_payement) ";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete);
                
                rs = pst.executeQuery(requete);
                while(rs.next()){
                montant.add(rs.getDouble("montant"));
                mois.add("'"+rs.getString("mois")+"'");
                         
            %>

  <script>
      var mois = <%=mois%>
      var montant = <%=montant%>
       
    var ctx = document.getElementById("myChart2").getContext('2d');
    var myChart = new Chart(ctx, {
      type: 'bar',
      data: {
        labels: mois,
        datasets: [{
          label: 'histogramme',
          data: montant,
           
         
          backgroundColor: 'rgb(57,70,90)',
          borderWidth: 2.5,
          pointBackgroundColor: '#ffffff',
          pointRadius: 4
        }]
      },
      options: {
        legend: {
          display: false
        },
        scales: {
          yAxes: [{
            ticks: {
              beginAtZero: true,
              
            }
          }],
          xAxes: [{
            ticks: {
              display: true
            },
            gridLines: {
              display: false
            }
          }]
        },
      }
    });


  </script>
               <%
           }
           %>
  <% 
               ArrayList<Double> montants = new ArrayList<>();
              ArrayList<String> numero = new ArrayList<>();
                Connection conn; 
                PreparedStatement pt;
                ResultSet res;
                String requete1 = "select sum(payement.montant_paye) as montants,num_transport as numero from voyage,payement group by num_transport";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pt = con.prepareStatement(requete1);
                
                res = pt.executeQuery(requete1);
                while(res.next()){
                
                 montants.add(res.getDouble("montants"));
                numero.add("'"+res.getString("numero")+"'");
                         
            %>       
    <script>
        var numero = <%=numero%>
      var montants = <%=montants%>
   var ctx = document.getElementById("myChart4").getContext('2d');
    var myChart = new Chart(ctx, {
      type: 'line',
      data: {
        labels: numero ,
        datasets: [{
          label: 'Statistics',
          data: montants,
          borderWidth: 2,
          backgroundColor: 'grey',
          borderColor: 'rgb(87,75,104)',
          borderWidth: 2.5,
          pointBackgroundColor: '#ffffff',
          pointRadius: 4
        }]
      },
      options: {
        legend: {
          display: false
        },
        scales: {
          yAxes: [{
            ticks: {
              beginAtZero: true,
              //stepSize: 150
            }
          }],
          xAxes: [{
            ticks: {
              display: true
            },
            gridLines: {
              display: false
            }
          }]
        },
      }
    });
    
</script>
        <%
           }
           %>  
 
   <% 
               
                Connection connex; 
                PreparedStatement ppt;
                ResultSet result;
                String sql = "select sum(billet.prix) as totalprix,sum(payement.reste) as totalreste,sum(payement.montant_paye) as totalmontant from billet,payement WHERE billet.num_billet=payement.num_billet";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                connex = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                ppt = con.prepareStatement(sql);
                
                result = pst.executeQuery(sql);
                while(result.next()){
                String prix = result.getString("totalprix");
                String reste = result.getString("totalreste"); 
                String montantpaye = result.getString("totalmontant");
                         
            %>           
<script>
    var ctx = document.getElementById("myChart").getContext('2d');
    var myChart = new Chart(ctx, {
      type: 'pie',
      data: {
        datasets: [{
          data: [
            <%=prix%>,<%=reste%>,<%=montantpaye%>
          ],
          backgroundColor: [
            'green',
            '#5a69',
            'blue'
            
          ],
          label: 'histogramme'
        }],
        labels: [
         " totalPrix","totalReste","totalMontant"
        ],
      },
      options: {
        responsive: true,
        legend: {
          position: 'bottom',
        },
      }
    });
    </script>
    <%
        }
    %>
    
    <% 
               ArrayList<Double> destination = new ArrayList<>();
              ArrayList<String> lieu_voyage = new ArrayList<>();
              Connection conne; 
                PreparedStatement p;
                ResultSet r;
                String sql1 = "SELECT lieu_voyage,(COUNT(matricule)) as destination from voyage GROUP BY lieu_voyage";
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                conne = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                p = conne.prepareStatement(sql1);
                
                r = p.executeQuery(sql1);
                while(r.next()){
                destination.add(r.getDouble("destination"));
                lieu_voyage.add("'"+r.getString("lieu_voyage")+"'");
                         
            %>
    <script>
        var lieu_voyage = <%=lieu_voyage%>
      var destination = <%=destination%>
        var ctx = document.getElementById("myChart3").getContext('2d');
    var myChart = new Chart(ctx, {
      type: 'doughnut',
      data: {
        datasets: [{
          data: 
            destination
          ,
          backgroundColor: [
            '#574B90',
            '#28a745',
            '#ffc107',
            '#dc3545',
            '#343a40',
          ],
          label: 'statistique'
        }],
        labels: 
          lieu_voyage
        ,
      },
      options: {
        responsive: true,
        legend: {
          position: 'bottom',
        },
      }
    });
    </script>
    <%
        }
    %>
  <script src="../dist/js/scripts.js"></script>
  <script src="../dist/js/custom.js"></script>
  <script src="../dist/js/demo.js"></script>
</body>
</html>