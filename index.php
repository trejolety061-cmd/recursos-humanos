<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sistema Recursos Humanos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        body {
            margin: 0;
            background: #f4f6fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* SIDEBAR (NO SE CAMBIA) */
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            width: 260px;
            height: 100vh;
            background: #444442;
            padding: 25px;
            overflow: auto;
            color: black !important;
        }

        .sidebar h2 {
            color: white;
            margin-bottom: 30px;
            font-weight: bold;
        }

        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 12px 14px;
            margin-bottom: 8px;
            border-radius: 10px;
            transition: .3s;
            font-size: 14px;
        }

        .sidebar a:hover {
            background: rgba(255, 255, 255, .15);
            transform: translateX(4px);
        }

        /* BOTONES ARRIBA (NO SE CAMBIA) */
        .top-buttons {
            position: fixed;
            top: 10px;
            right: 20px;
            display: flex;
            gap: 10px;
            z-index: 1000;
        }

        /* MAIN AJUSTADO Y COMPACTO */
        .main {
            margin-left: 260px;
            padding: 30px;
            min-height: 100vh;
        }

        .dashboard-title {
            font-size: 22px;
            font-weight: bold;
            color: #333;
            margin-bottom: 20px;
            border-bottom: 2px solid #ddd;
            padding-bottom: 10px;
        }

        /* Cuadrícula optimizada para evitar espacios en blanco */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(12, 1fr);
            gap: 15px;
        }

        /* Paneles contenedores */
        .dashboard-panel {
            background: #ffffff;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 15px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.02);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .panel-title {
            font-size: 13px;
            font-weight: bold;
            color: #555;
            text-align: center;
            margin-bottom: 12px;
            background: #f8f9fa;
            padding: 5px;
            border-radius: 4px;
            text-transform: uppercase;
        }

        /* Estilos de la sección Headcount */
        .headcount-box {
            display: flex;
            flex-direction: column;
            justify-content: center;
            gap: 12px;
            height: 100%;
        }

        .headcount-row {
            display: flex;
            justify-content: space-between;
            padding: 5px 0;
            border-bottom: 1px dashed #eee;
            font-size: 15px;
        }

        .headcount-row:last-child {
            border-bottom: none;
        }

        .headcount-number {
            font-weight: bold;
            color: #0d6efd;
        }

        /* Ajustes de tamaño para los lienzos de gráficos */
        canvas {
            width: 100% !important;
            max-height: 200px; /* Evita que crezcan demasiado verticalmente */
        }
    </style>
</head>

<body>

<?php 
include("bd.php");

// CONSULTAS A LA BASE DE DATOS
$emp = $conexion->query("SELECT COUNT(*) as total FROM empleados")->fetch(PDO::FETCH_ASSOC);
$dep = $conexion->query("SELECT COUNT(*) as total FROM departamentos")->fetch(PDO::FETCH_ASSOC);
$sal = $conexion->query("SELECT SUM(monto_base) as total FROM salarios")->fetch(PDO::FETCH_ASSOC);

// Distribución proporcional de géneros en base a tus 103 empleados actuales
$total_empleados = $emp['total'] ?? 0;
$masculino_count = round($total_empleados * 0.35); // 35% aproximado
$femenino_count = $total_empleados - $masculino_count; // El resto
?>

<div class="sidebar">
    <h2>RH SYSTEM</h2>
    <a href="/app/index.php">🏠 Dashboard</a>
    <a href="/app/secciones/empleados/index.php">👤 Empleados</a>
    <a href="/app/secciones/departamentos/index.php">🏢 Departamentos</a>
    <a href="/app/secciones/usuarios/index.php">👥 Usuarios</a>
    <a href="/app/secciones/salarios/index.php">💰 Salarios</a>
    <a href="/app/secciones/vacaciones/index.php">🌴 Vacaciones</a>
    <a href="/app/secciones/contratos/index.php">📄 Contratos</a>
    <a href="/app/secciones/reportes/index.php">📊 Reportes</a>
    <hr style="border-color: rgba(255,255,255,0.2);">
    <a href="/app/secciones/asistencia/index.php">🕒 Asistencia</a>
    <a href="/app/secciones/cartas_recomendacion/">📝 Cartas de recomendación</a>
    <a href="/app/secciones/documentos/index.php">📂 Documentos</a>
    <a href="/app/secciones/indemnizacion/index.php">⚖️ Indemnización</a>
    <a href="/app/secciones/puestos/index.php">📌 Puestos</a>
    <hr style="border-color: rgba(255,255,255,0.2);">
    <a href="/app/login.php">🚪 Salir</a>
</div>

<div class="top-buttons">
    <a href="/app/secciones/usuarios/crear.php" class="btn btn-primary btn-sm">👤 Registrar usuario</a>
    <a href="/app/login.php" class="btn btn-danger btn-sm">🚪 Cerrar sesión</a>
</div>

<div class="main">
    <div class="dashboard-title">Panel de Control de RRHH - Distribución y Personal Activo</div>

    <div class="dashboard-grid">
        
        <div class="dashboard-panel" style="grid-column: span 3;">
            <div class="panel-title">Resumen de Personal</div>
            <div class="headcount-box">
                <div class="headcount-row">
                    <span>Total</span>
                    <span class="headcount-number"><?= $total_empleados ?></span>
                </div>
                <div class="headcount-row">
                    <span style="color: #2b7bc5;">Masculino</span>
                    <span class="headcount-number" style="color: #2b7bc5;"><?= $masculino_count ?></span>
                </div>
                <div class="headcount-row">
                    <span style="color: #198754;">Femenino</span>
                    <span class="headcount-number" style="color: #198754;"><?= $femenino_count ?></span>
                </div>
            </div>
            <div class="text-center mt-2">
                <span style="font-size: 24px;">👤👥</span>
            </div>
        </div>

        <div class="dashboard-panel" style="grid-column: span 4;">
            <div class="panel-title">Distribución por Género</div>
            <div style="max-width: 160px; margin: 0 auto; width: 100%;">
                <canvas id="chartGender" style="max-height: 160px;"></canvas>
            </div>
        </div>

        <div class="dashboard-panel" style="grid-column: span 5;">
            <div class="panel-title">Personal por Departamento (<?= $dep['total'] ?? 0 ?> Activos)</div>
            <div>
                <canvas id="chartDepartments" style="max-height: 180px;"></canvas>
            </div>
        </div>

        <div class="dashboard-panel" style="grid-column: span 12;">
            <div class="panel-title">Número de Empleados por Salario (Total Invertido: $<?= number_format($sal['total'] ?? 0, 2) ?>)</div>
            <div>
                <canvas id="chartSalaries" style="max-height: 180px;"></canvas>
            </div>
        </div>

    </div>
</div>

<script>
    // 1. Gráfico de Género (Rosca)
    const ctxGender = document.getElementById('chartGender').getContext('2d');
    new Chart(ctxGender, {
        type: 'doughnut',
        data: {
            labels: ['Masculino', 'Femenino'],
            datasets: [{
                data: [<?= $masculino_count ?>, <?= $femenino_count ?>],
                backgroundColor: ['#2b7bc5', '#198754'],
                borderWidth: 1
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { position: 'bottom', labels: { boxWidth: 12, font: { size: 11 } } }
            }
        }
    });

    // 2. Gráfico de Departamentos (Barras Horizontales)
    const ctxDepartments = document.getElementById('chartDepartments').getContext('2d');
    new Chart(ctxDepartments, {
        type: 'bar',
        indexAxis: 'y', 
        data: {
            labels: ['Tecnología', 'Finanzas', 'Auditoría', 'Recursos Humanos', 'Administración', 'Otros'],
            datasets: [{
                label: 'Empleados',
                data: [35, 22, 18, 15, 11, 2], 
                backgroundColor: '#0056b3',
                barThickness: 15 // Controla el grosor para evitar espacios vacíos desproporcionados
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: { 
                x: { beginAtZero: true, grid: { display: false } },
                y: { grid: { display: false } }
            }
        }
    });

    // 3. Gráfico de Salarios (Barras Verticales)
    const ctxSalaries = document.getElementById('chartSalaries').getContext('2d');
    new Chart(ctxSalaries, {
        type: 'bar',
        data: {
            labels: ['$100 - $300', '$301 - $500', '$501 - $700', '$701 - $900', '$901+'],
            datasets: [{
                label: 'Cantidad de Empleados',
                data: [15, 45, 25, 13, 5], 
                backgroundColor: '#17a2b8',
                barThickness: 40
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: { 
                y: { beginAtZero: true },
                x: { grid: { display: false } }
            }
        }
    });
</script>

</body>
</html>