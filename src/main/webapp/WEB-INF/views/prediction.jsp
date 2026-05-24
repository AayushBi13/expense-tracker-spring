<html>

<head>

    <title>Prediction</title>

    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
            rel="stylesheet">

    <link
            rel="stylesheet"
            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link
            href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap"
            rel="stylesheet">

    <style>

        body{
            font-family:'Poppins',sans-serif;
            background:#f4f7fe;
        }

        .sidebar{
            width:250px;
            height:100vh;
            position:fixed;
            background:#111827;
            padding-top:30px;
        }

        .sidebar h2{
            color:white;
            text-align:center;
            margin-bottom:40px;
        }

        .sidebar a{
            display:block;
            color:#d1d5db;
            padding:15px 30px;
            text-decoration:none;
        }

        .sidebar a:hover{
            background:#1f2937;
            color:white;
        }

        .main-content{
            margin-left:250px;
            padding:30px;
        }

        .prediction-card{
            background:white;
            border-radius:20px;
            padding:40px;
            box-shadow:0 10px 25px rgba(0,0,0,0.08);
        }

        .warning{
            color:#dc2626;
            font-weight:600;
        }

        .safe{
            color:#16a34a;
            font-weight:600;
        }

    </style>

</head>

<body>

<div class="sidebar">

    <h2>

        <i class="fa-solid fa-wallet"></i>

        Expense Tracker

    </h2>

    <a href="/">
        Dashboard</a>

    <a href="/expenses">
        Expenses</a>

    <a href="/expenses/add">
        Add Expense</a>

    <a href="/prediction">
        Prediction</a>

</div>

<div class="main-content">

    <h1 class="mb-4">

        <i class="fa-solid fa-chart-pie"></i>

        Expense Prediction

    </h1>

    <div class="prediction-card">

        <h3 class="mb-4">

            Current Month Expenses:
            &#8377;${currentMonthExpenses}

        </h3>

        <h3 class="mb-4">

            Predicted End Month Expense:
            &#8377;${predictedExpense}

        </h3>

        <h2 class="${overspending ? 'warning' : 'safe'}">

            ${overspending
                    ? "WARNING: Overspending Expected!"
                    : "Spending is Under Control"}

        </h2>

    </div>

</div>

</body>

</html>