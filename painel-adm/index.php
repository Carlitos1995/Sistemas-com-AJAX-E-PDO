<?php   

//verificação para o login
require_once("../conexao.php");
require_once("../config.php");

@session_start();
if(!isset($_SESSION['nome_utilizador']) || $_SESSION['nivel_utilizador'] != 'admin'){
    header("location:../index.php");
}


$notificacoes = 3;

//VARIÁVEIS DOS MENUS
$item1 = 'home';
$item2 = 'medicos';
$item3 = 'func';
$item4 = 'utilizadores';
$item5 = 'espec';
$item6 = 'notificacoes';

//VERIFICAR QUAL O MENU CLICADO E PASSAR A CLASSE ATIVO
if(@$_GET['acao'] == $item1){
    $item1ativo = 'active';
}elseif(@$_GET['acao'] == $item2 or isset($_GET[$item2])){
    $item2ativo = 'active';
}elseif(@$_GET['acao'] == $item3){
    $item3ativo = 'active';
}elseif(@$_GET['acao'] == $item4 or isset($_GET[$item4])){
    $item4ativo = 'active';
}elseif(@$_GET['acao'] == $item5){
    $item5ativo = 'active';
}elseif(@$_GET['acao'] == $item6){
    $item6ativo = 'active';
}else{
    $item1ativo = 'active';
}


?>



<!DOCTYPE html>
<html lang="pt-br">

<head>
	<title>Painel Administrativo</title>
 
	<meta charset="utf-8">
	 <!--PARA SER RESPONSIVO -->
	<meta name="viewport" content="width=device-width, initial-scale=1">
        
    <!--Usando um arquivo do bootstrap que eu baixei-->
    <link rel="stylesheet" href="../bootstrap/bootstrap.min.css">

    <link rel="stylesheet" href="../css/painel.css">

    <!--REFERENCIA PARA O FAVICON -->
   
	<link rel="shortcut icon" href="../img/favicon/favicon.ico" type="image/x-icon">
	<link rel="icon" href="../img/favicon/favicon2.ico" type="image/x-icon">

    <!--PARA CARREGAR ICON DO MENU -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.css">
     
      <script src="../ajax/jquery.min.js"></script>
   

     <!--<script src="../js/jquery-3.2.1.min.js"></script>--> 
     <script src="../js/popper.min.js"></script>
     <script src="../bootstrap/bootstrap.min.js"></script>
     
    
</head>

<body>

    <nav class="navbar navbar-light bg-light">
        <div class="col-md-12">
            <img class="float-left" src="../img/logo-painel.png">
            <li class="float-right nav-item dropdown">

                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                    Administrador - <?php echo $_SESSION['nome_utilizador']; ?>
                </a>

                <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <a class="dropdown-item" href="../logout.php"> Sair</a>
                </div>
            </li>

        </div>
    </nav>



   <div class="container-fluid mt-4">

        <div class="row">
            <div class="col-md-3 col-sm-12 mb-4">
                <div class="nav flex-column nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                    <a class="nav-link <?php echo $item1ativo ?>" id="v-pills-home-tab" href="index.php?acao=<?php echo $item1 ?>" role="tab" aria-controls="v-pills-home" aria-selected="true"><i class="fas fa-home mr-1"></i>Home</a>

                    <a class="nav-link <?php echo $item2ativo ?>"  id="link-medicos"  href="index.php?acao=<?php echo $item2 ?>" role="tab" aria-controls="v-pills-profile"  aria-selected="false"><i class="fas fa-user-md mr-1"></i>Cadastro de Médicos</a>

                    <a class="nav-link <?php echo $item3ativo ?>" id="v-pills-messages-tab"  href="index.php?acao=<?php echo $item3 ?>" role="tab" aria-controls="v-pills-messages" aria-selected="false"><i class="far fa-user mr-1"></i>Cadastro de Funcionários</a>

                    <a class="nav-link <?php echo $item4ativo ?>" id="v-pills-messages-tab"  href="index.php?acao=<?php echo $item4 ?>" role="tab" aria-controls="v-pills-messages" aria-selected="false"><i class="far fa-user mr-1"></i>Cadastro de Utilizadores</a>

                    <a class="nav-link <?php echo $item5ativo ?>" id="v-pills-messages-tab"  href="index.php?acao=<?php echo $item5 ?>" role="tab" aria-controls="v-pills-messages" aria-selected="false"><i class="far fa-user mr-1"></i>Especializações</a>

                    <?php   if($notificacoes > 0){ ?>
                        <a class="nav-link <?php echo $item6ativo ?>" id="v-pills-messages-tab"  href="index.php?acao=<?php echo $item6 ?>" role="tab" aria-controls="v-pills-messages" aria-selected="false"><i class="far fa-user mr-1"></i>Notificações</a>
                    <?php   } ?>
                </div>
            </div>
            <div class="col-md-9 col-sm-12">
                <div class="tab-content" id="v-pills-tabContent">

                    
                    <div class="tab-pane fade show active"  role="tabpanel">
                        <?php if(@$_GET['acao'] == $item1){
                            include_once($item1.".php"); 
                        }elseif(@$_GET['acao'] == $item2 or isset($_GET[$item2])){
                            include_once($item2.".php"); 
                        }elseif(@$_GET['acao'] == $item3){
                            include_once($item3.".php"); 
                        }elseif(@$_GET['acao'] == $item4 or isset($_GET[$item4])){
                            include_once($item4.".php");
                        }elseif(@$_GET['acao'] == $item5){
                            include_once($item5.".php"); 
                        }elseif(@$_GET['acao'] == $item6){
                            include_once($item6.".php"); 
                        }else{
                            include_once($item1.".php"); 
                        }
                        ?>
                    </div>

                    

                </div>
            </div>
        </div>
        
    </div>


</body>
</html>