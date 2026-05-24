<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<%@ taglib prefix="fmt"
           uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>

<head>

    <title>Expenses</title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link
            href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@500;700&display=swap"
            rel="stylesheet">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{
            font-family:'Inter',sans-serif;
            background:#f7f7f5;
            color:#111827;
        }

        .layout{
            display:grid;
            grid-template-columns:220px 1fr;
            min-height:100vh;
        }

        .sidebar{
            border-right:1px solid #e5e7eb;
            background:#fafafa;
            padding:32px 20px;
        }

        .brand{
            display:flex;
            align-items:center;
            gap:10px;
            margin-bottom:40px;
        }

        .brand-dot{
            width:10px;
            height:10px;
            border-radius:50%;
            background:#111827;
        }

        .brand h2{
            font-size:18px;
            font-weight:600;
        }

        nav{
            display:flex;
            flex-direction:column;
            gap:6px;
        }

        .nav-item{
            text-decoration:none;
            color:#4b5563;
            padding:12px 14px;
            border-radius:10px;
            transition:0.2s;
            font-weight:500;
        }

        .nav-item:hover{
            background:white;
        }

        .nav-item.active{
            background:white;
            color:#111827;
            box-shadow:0 1px 2px rgba(0,0,0,0.04);
        }

        .content{
            padding:40px;
        }

        .page-header{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:30px;
        }

        .page-header h1{
            font-size:32px;
            font-weight:700;
            letter-spacing:-1px;
        }

        .page-header p{
            margin-top:6px;
            color:#6b7280;
        }

        .add-btn{
            border:none;
            background:#111827;
            color:white;
            padding:12px 18px;
            border-radius:12px;
            font-weight:500;
            cursor:pointer;
            transition:0.2s;
        }

        .add-btn:hover{
            opacity:0.9;
        }

        .panel{
            background:white;
            border:1px solid #ececec;
            border-radius:18px;
            padding:24px;
        }

        .panel-header{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:22px;
        }

        .panel-header h3{
            font-size:18px;
            font-weight:600;
        }

        .entry-count{
            color:#6b7280;
            font-size:14px;
        }

        .expense-table{
            width:100%;
            border-collapse:collapse;
        }

        .expense-table th{
            text-align:left;
            padding:16px 10px;
            font-size:13px;
            color:#6b7280;
            border-bottom:1px solid #ececec;
        }

        .expense-table td{
            padding:18px 10px;
            border-bottom:1px solid #f3f4f6;
        }

        .expense-table tbody tr{
            transition:0.2s;
        }

        .expense-table tbody tr:hover{
            background:#fafafa;
        }

        .category-cell{
            display:flex;
            align-items:center;
            gap:10px;
        }

        .category-dot{
            width:8px;
            height:8px;
            border-radius:50%;
            background:#2563eb;
        }

        .money{
            font-family:'JetBrains Mono',monospace;
            font-weight:600;
        }

        .action-group{
            display:flex;
            gap:10px;
        }

        .delete-btn{
            text-decoration:none;
            color:#dc2626;
            font-size:14px;
            font-weight:500;
        }

        .delete-btn:hover{
            text-decoration:underline;
        }

        .modal-overlay{
            position:fixed;
            inset:0;
            background:rgba(0,0,0,0.25);
            display:none;
            align-items:center;
            justify-content:center;
            z-index:1000;
        }

        .modal{
            width:420px;
            background:white;
            border-radius:18px;
            padding:24px;
            border:1px solid #ececec;
        }

        .modal-header{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:24px;
        }

        .modal-header h3{
            font-size:20px;
            font-weight:600;
        }

        .close-btn{
            background:none;
            border:none;
            font-size:20px;
            cursor:pointer;
            color:#6b7280;
        }

        .form-group{
            margin-bottom:18px;
        }

        .form-group label{
            display:block;
            margin-bottom:8px;
            font-size:14px;
            font-weight:500;
        }

        .form-control{
            width:100%;
            padding:12px;
            border:1px solid #d1d5db;
            border-radius:12px;
            font-family:'Inter',sans-serif;
            background:white;
        }

        .form-control:focus{
            outline:none;
            border-color:#111827;
        }

        .submit-btn{
            width:100%;
            border:none;
            background:#111827;
            color:white;
            padding:14px;
            border-radius:12px;
            font-weight:600;
            cursor:pointer;
        }

        .submit-btn:hover{
            opacity:0.95;
        }

        @media(max-width:768px){

            .layout{
                grid-template-columns:1fr;
            }

            .sidebar{
                display:none;
            }

            .content{
                padding:20px;
            }

            .page-header{
                flex-direction:column;
                align-items:flex-start;
                gap:20px;
            }

            .modal{
                width:90%;
            }
        }

    </style>

</head>

<body>

<div class="layout">

    <aside class="sidebar">

        <div class="brand">

            <div class="brand-dot"></div>

            <h2>ExpenseTracker</h2>

        </div>

        <nav>

            <a class="nav-item"
               href="/">

                Dashboard

            </a>

            <a class="nav-item active"
               href="/expenses">

                Expenses

            </a>

        </nav>

    </aside>

    <main class="content">

        <header class="page-header">

            <div>

                <h1>Expenses</h1>

                <p>
                    Manage and review your financial activity.
                </p>

            </div>

            <button class="add-btn"
                    onclick="openModal()">

                Add Expense

            </button>

        </header>

        <section class="panel">

            <div class="panel-header">

                <h3>

                    Recent Entries

                </h3>

                <span class="entry-count">

                    ${expenses.size()} expenses

                </span>

            </div>

            <table class="expense-table">

                <thead>

                <tr>

                    <th>Title</th>

                    <th>Category</th>

                    <th>Date</th>

                    <th>Amount</th>

                    <th>Action</th>

                </tr>

                </thead>

                <tbody>

                <c:forEach var="expense"
                           items="${expenses}">

                    <tr>

                        <td>

                                ${expense.title}

                        </td>

                        <td>

                            <div class="category-cell">

                                <span class="category-dot">

                                </span>

                                    ${expense.category.name}

                            </div>

                        </td>

                        <td>

                                ${expense.date}

                        </td>

                        <td class="money">

                            ₹<fmt:formatNumber
                                value="${expense.amount}"
                                minFractionDigits="2"
                                maxFractionDigits="2"/>

                        </td>

                        <td>

                            <div class="action-group">

                                <a class="delete-btn"
                                   href="/expenses/delete/${expense.id}">

                                    Delete

                                </a>

                            </div>

                        </td>

                    </tr>

                </c:forEach>

                </tbody>

            </table>

        </section>

    </main>

</div>

<div class="modal-overlay"
     id="expenseModal">

    <div class="modal">

        <div class="modal-header">

            <h3>Add Expense</h3>

            <button class="close-btn"
                    onclick="closeModal()">

                ×

            </button>

        </div>

        <form action="/expenses/save"
              method="post">

            <div class="form-group">

                <label>Title</label>

                <input type="text"
                       name="title"
                       class="form-control"
                       required>

            </div>

            <div class="form-group">

                <label>Amount</label>

                <input type="number"
                       step="0.01"
                       name="amount"
                       class="form-control"
                       required>

            </div>

            <div class="form-group">

                <label>Category</label>

                <select name="category.id"
                        class="form-control">

                    <option value="1">

                        Food

                    </option>

                    <option value="2">

                        Travel

                    </option>

                    <option value="3">

                        Shopping

                    </option>

                    <option value="4">

                        Bills

                    </option>

                    <option value="5">

                        Entertainment

                    </option>

                </select>

            </div>

            <div class="form-group">

                <label>Date</label>

                <input type="date"
                       name="date"
                       class="form-control">

            </div>

            <button type="submit"
                    class="submit-btn">

                Save Expense

            </button>

        </form>

    </div>

</div>

<script>

    function openModal(){

        document
            .getElementById('expenseModal')
            .style.display='flex';
    }

    function closeModal(){

        document
            .getElementById('expenseModal')
            .style.display='none';
    }

    window.onclick = function(event){

        const modal =
            document.getElementById('expenseModal');

        if(event.target === modal){

            closeModal();
        }
    }

</script>

</body>

</html>