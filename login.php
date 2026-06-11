<?php
session_start();

if($_POST){
    
    include("./bd.php");

    $sentencia = $conexion->prepare(
        "SELECT count(*) as n_usuario, usuario
        FROM tbl_usuarios
        WHERE usuario = :usuario
        AND password = :password"
    );

    $usuario = $_POST["usuario"];
    $password = $_POST["password"];

    $sentencia->bindParam(":usuario", $usuario);
    $sentencia->bindParam(":password", $password);

    $sentencia->execute();
    $registro = $sentencia->fetch(PDO::FETCH_LAZY);

    if($registro["n_usuario"] > 0){
        $_SESSION['usuario'] = $registro["usuario"];
        $_SESSION['logueado'] = true;
        header("location:index.php");
    } else {
        $mensaje = "Error: Usuario o contraseña incorrectos";
    }
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login - Sistema</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.1/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Iconos -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/tabler-icons.min.css">

<!-- Fuente -->
<link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&display=swap" rel="stylesheet">

<style>
body {
    margin: 0;
    height: 100vh;
    background: linear-gradient(135deg, #ffffffff, #ffffffff);
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Segoe UI', sans-serif;
}

/* Card */
.login-card {
    width: 100%;
    max-width: 400px;
    background: #162c46;
    border: 1px solid #2a5a8c;
    border-radius: 15px;
    padding: 2rem;
    color: #e0ecff;
    box-shadow: 0 0 25px rgba(0,0,0,0.4);
}

/* Título */
.login-title {
    font-family: 'Bebas Neue', sans-serif;
    font-size: 36px;
    letter-spacing: 3px;
    text-align: center;
    color: #7ab8ff;
    margin-bottom: 1.5rem;
}

/* Inputs */
.form-control {
    background: #1a3550;
    border: 1px solid #2a5a8c;
    color: #e0ecff;
    border-radius: 8px;
}

.form-control:focus {
    background: #1f3b5c;
    border-color: #4a9eff;
    box-shadow: 0 0 0 3px rgba(74,158,255,0.2);
    color: #fff;
}

/* Botón */
.btn-login {
    background: #1a3a5c;
    border: 1px solid #2a5a8c;
    color: #4a9eff;
    font-weight: 500;
    transition: 0.2s;
}

.btn-login:hover {
    background: #1e4a7a;
    color: #7ab8ff;
}

/* Error */
.alert {
    background: #3a1020;
    border: 1px solid #6a1a30;
    color: #ff9fb0;
}

/* Icono arriba */
.login-icon {
    width: 70px;
    height: 70px;
    margin: 0 auto 15px;
    background: #132a47;
    border: 1px solid #2a5a8c;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
}

.login-icon i {
    font-size: 30px;
    color: #4a9eff;
}
</style>

</head>

<body>

<div class="login-card">

    <div class="login-icon">
        <i class="ti ti-user"></i>
    </div>

    <div class="login-title">
        LOGIN
    </div>

    <?php if(isset($mensaje)){ ?>
        <div class="alert text-center">
            <?php echo $mensaje; ?>
        </div>
    <?php } ?>

    <form method="post">

        <div class="mb-3">
            <label class="form-label">Usuario</label>
            <input type="text" name="usuario" class="form-control" placeholder="Ingrese su usuario">
        </div>

        <div class="mb-3">
            <label class="form-label">Contraseña</label>
            <input type="password" name="password" class="form-control" placeholder="Ingrese su contraseña">
        </div>

        <div class="d-grid mt-3">
            <button type="submit" class="btn btn-login">
                <i class="ti ti-login"></i> Entrar
            </button>
        </div>

    </form>

</div>

</body>
</html>

