<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<%@ taglib prefix="fmt"
           uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>

<html>

<head>

    <title>Expense Tracker Dashboard</title>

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
            background:#f5f5f4;
            color:#111827;
        }

        .layout{
            display:grid;
            grid-template-columns:230px 1fr;
            min-height:100vh;
        }

        .sidebar{
            background:#fafaf9;
            border-right:1px solid #e7e5e4;
            padding:30px 18px;
        }

        .brand{
            display:flex;
            align-items:center;
            gap:10px;
            margin-bottom:42px;
        }

        .brand-logo{
            width:12px;
            height:12px;
            border-radius:50%;
            background:#111827;
        }

        .brand h2{
            font-size:19px;
            font-weight:700;
        }

        .nav{
            display:flex;
            flex-direction:column;
            gap:6px;
        }

        .nav a{
            text-decoration:none;
            color:#52525b;
            padding:13px 14px;
            border-radius:12px;
            transition:0.2s;
            font-weight:500;
        }

        .nav a:hover{
            background:white;
        }

        .nav .active{
            background:white;
            color:#111827;
            box-shadow:0 1px 2px rgba(0,0,0,0.04);
        }

        .main{
            padding:34px;
        }

        .topbar{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:30px;
        }

        .topbar h1{
            font-size:34px;
            font-weight:700;
            letter-spacing:-1px;
        }

        .topbar p{
            margin-top:6px;
            color:#71717a;
        }

        .budget-btn{
            border:none;
            background:#111827;
            color:white;
            padding:13px 18px;
            border-radius:14px;
            font-weight:600;
            cursor:pointer;
        }

        .stats-grid{
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:18px;
            margin-bottom:24px;
        }

        .card{
            background:white;
            border:1px solid #e7e5e4;
            border-radius:20px;
            padding:24px;
        }

        .stat-card{
            display:flex;
            gap:14px;
        }

        .stat-line{
            width:4px;
            border-radius:999px;
        }

        .blue{
            background:#2563eb;
        }

        .green{
            background:#059669;
        }

        .red{
            background:#dc2626;
        }

        .warn{
            background:#d97706;
        }

        .good{
            background:#059669;
        }

        .info{
            background:#2563eb;
        }

        .stat-label{
            font-size:14px;
            color:#71717a;
        }

        .stat-value{
            margin-top:10px;
            font-size:30px;
            font-family:'JetBrains Mono',monospace;
            letter-spacing:-1px;
        }

        .grid-2{
            display:grid;
            grid-template-columns:1.1fr 1fr;
            gap:20px;
            margin-bottom:24px;
        }

        .section-title{
            font-size:18px;
            font-weight:600;
            margin-bottom:20px;
        }

        .forecast-grid{
            display:grid;
            grid-template-columns:1fr 1fr;
            gap:14px;
            margin-bottom:22px;
        }

        .forecast-box{
            border:1px solid #e7e5e4;
            border-radius:14px;
            padding:16px;
        }

        .forecast-box span{
            display:block;
            font-size:13px;
            color:#71717a;
            margin-bottom:10px;
        }

        .forecast-box strong{
            font-size:20px;
            font-family:'JetBrains Mono',monospace;
        }

        .budget-header{
            display:flex;
            justify-content:space-between;
            margin-bottom:12px;
            font-size:13px;
            color:#71717a;
        }

        .progress{
            width:100%;
            height:14px;
            background:#e5e7eb;
            border-radius:999px;
            overflow:hidden;
            margin-bottom:22px;
        }

        .progress-fill{
            height:100%;
            width:0%;
            background:linear-gradient(
                    90deg,
                    #111827,
                    #374151
            );
            border-radius:999px;
            transition:width 0.7s ease;
        }

        .trend-live{
            display:flex;
            flex-direction:column;
            gap:18px;
        }

        .trend-stat{
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:15px 16px;
            border:1px solid #e7e5e4;
            border-radius:14px;
        }

        .trend-stat span{
            font-size:13px;
            color:#71717a;
        }

        .trend-stat strong{
            font-size:18px;
            font-family:'JetBrains Mono',monospace;
        }

        .trend-graph{
            height:200px;
            border:1px solid #e7e5e4;
            border-radius:18px;
            padding:16px 16px 36px 16px;
            position:relative;
            overflow:hidden;
            background:white;
        }

        .graph-grid{
            position:absolute;
            inset:0;
            display:grid;
            grid-template-rows:repeat(4,1fr);
            padding:0 0 36px 0;
        }

        .graph-grid div{
            border-top:1px solid #f1f5f9;
        }

        .graph-svg{
            width:100%;
            height:100%;
            position:relative;
            z-index:2;
            display:block;
        }

        .trend-labels{
            position:absolute;
            bottom:10px;
            left:16px;
            right:16px;
            display:flex;
            justify-content:space-between;
            font-size:11px;
            color:#a1a1aa;
            letter-spacing:0.02em;
        }

        .suggestion-grid{
            display:grid;
            grid-template-columns:1fr 1fr;
            gap:20px;
            margin-bottom:24px;
        }

        .suggestion{
            display:flex;
            gap:12px;
            margin-bottom:18px;
        }

        .suggestion-dot{
            width:10px;
            height:10px;
            border-radius:50%;
            margin-top:7px;
            flex-shrink:0;
        }

        .suggestion strong{
            display:block;
            margin-bottom:4px;
            font-size:14px;
        }

        .suggestion p{
            font-size:13px;
            color:#71717a;
            line-height:1.5;
        }

        .insight{
            border:1px solid #e7e5e4;
            border-radius:12px;
            padding:14px;
            margin-bottom:12px;
            line-height:1.6;
            color:#374151;
            font-size:14px;
        }

        .expense-table{
            width:100%;
            border-collapse:collapse;
        }

        .expense-table th{
            text-align:left;
            padding:16px 10px;
            color:#71717a;
            font-size:13px;
            border-bottom:1px solid #e7e5e4;
        }

        .expense-table td{
            padding:18px 10px;
            border-bottom:1px solid #f4f4f5;
        }

        .expense-table tr:hover{
            background:#fafafa;
        }

        .category{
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

        .modal-overlay{
            position:fixed;
            inset:0;
            background:rgba(0,0,0,0.25);
            display:none;
            align-items:center;
            justify-content:center;
        }

        .modal{
            width:420px;
            background:white;
            border-radius:18px;
            padding:24px;
            border:1px solid #e7e5e4;
        }

        .modal-header{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:20px;
        }

        .close-btn{
            border:none;
            background:none;
            font-size:22px;
            cursor:pointer;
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
            padding:13px;
            border:1px solid #d4d4d8;
            border-radius:12px;
            font-family:'Inter',sans-serif;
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

        @media(max-width:1100px){

            .stats-grid,
            .grid-2,
            .suggestion-grid{
                grid-template-columns:1fr;
            }
        }

        @media(max-width:768px){

            .layout{
                grid-template-columns:1fr;
            }

            .sidebar{
                display:none;
            }

            .main{
                padding:20px;
            }

            .topbar{
                flex-direction:column;
                align-items:flex-start;
                gap:18px;
            }
        }

    </style>

</head>

<body>

<div class="layout">

    <aside class="sidebar">

        <div class="brand">

            <div class="brand-logo"></div>

            <h2>ExpenseTracker</h2>

        </div>

        <div class="nav">

            <a class="active"
               href="/">

                Dashboard

            </a>

            <a href="/expenses">

                Expenses

            </a>

        </div>

    </aside>

    <main class="main">

        <div class="topbar">

            <div>

                <h1>

                    Financial Overview

                </h1>

                <p>

                    Monitor spending, forecasts and budgeting insights.

                </p>

            </div>

            <button class="budget-btn"
                    onclick="toggleBudgetModal()">

                Set Budget

            </button>

        </div>

        <section class="stats-grid">

            <div class="card stat-card">

                <div class="stat-line blue"></div>

                <div>

                    <div class="stat-label">

                        Total Expenses

                    </div>

                    <div class="stat-value">

                        ₹<fmt:formatNumber
                            value="${totalExpenses}"
                            minFractionDigits="2"
                            maxFractionDigits="2"/>

                    </div>

                </div>

            </div>

            <div class="card stat-card">

                <div class="stat-line green"></div>

                <div>

                    <div class="stat-label">

                        Total Entries

                    </div>

                    <div class="stat-value">

                        ${expenseCount}

                    </div>

                </div>

            </div>

            <div class="card stat-card">

                <div class="stat-line red"></div>

                <div>

                    <div class="stat-label">

                        Highest Expense

                    </div>

                    <div class="stat-value">

                        ₹<fmt:formatNumber
                            value="${highestExpense}"
                            minFractionDigits="2"
                            maxFractionDigits="2"/>

                    </div>

                </div>

            </div>

        </section>

        <section class="grid-2">

            <div class="card">

                <div class="section-title">

                    Forecast Overview

                </div>

                <div class="forecast-grid">

                    <div class="forecast-box">

                        <span>

                            Predicted Month-End

                        </span>

                        <strong>

                            ₹<fmt:formatNumber
                                value="${predictedExpense}"
                                minFractionDigits="2"
                                maxFractionDigits="2"/>

                        </strong>

                    </div>

                    <div class="forecast-box">

                        <span>

                            Trend Multiplier

                        </span>

                        <strong>

                            <fmt:formatNumber
                                    value="${trendMultiplier}"
                                    minFractionDigits="2"
                                    maxFractionDigits="2"/>

                        </strong>

                    </div>

                    <div class="forecast-box">

                        <span>

                            Risk Level

                        </span>

                        <strong>

                            ${riskLevel}

                        </strong>

                    </div>

                    <div class="forecast-box">

                        <span>

                            Monthly Budget

                        </span>

                        <strong id="budgetDisplay">

                            ₹15,000.00

                        </strong>

                    </div>

                </div>

                <div class="budget-header">

                    <span>

                        Budget Utilization

                    </span>

                    <span id="budgetPercent">

                        0%

                    </span>

                </div>

                <div class="progress">

                    <div class="progress-fill"
                         id="progressFill">

                    </div>

                </div>

                <div class="trend-live">

                    <div class="trend-stat">

                        <span>

                            Current Spend

                        </span>

                        <strong>

                            ₹<fmt:formatNumber
                                value="${totalExpenses}"
                                minFractionDigits="2"
                                maxFractionDigits="2"/>

                        </strong>

                    </div>

                    <div class="trend-stat">

                        <span>

                            Forecast Confidence

                        </span>

                        <strong id="confidenceText">

                            Moderate

                        </strong>

                    </div>

                    <div class="trend-graph">

                        <div class="graph-grid">

                            <div></div>
                            <div></div>
                            <div></div>
                            <div></div>

                        </div>

                        <svg class="graph-svg"
                             id="trendSvg"
                             viewBox="0 0 100 60"
                             preserveAspectRatio="none">
                        </svg>

                        <div class="trend-labels">

                            <span>Start</span>
                            <span>Current</span>
                            <span>Forecast</span>

                        </div>

                    </div>

                </div>

            </div>

            <div class="card">

                <div class="section-title">

                    Suggestions

                </div>

                <div id="dynamicSuggestions">

                </div>

            </div>

        </section>

        <section class="suggestion-grid">

            <div class="card">

                <div class="section-title">

                    Forecast Interpretation

                </div>

                <div class="insight">

                    Trend multiplier measures how quickly
                    your spending is increasing.

                </div>

                <div class="insight">

                    Forecasts update dynamically whenever
                    new expense entries are added.

                </div>

                <div class="insight">

                    Budget utilization estimates how close
                    you are to your monthly spending limit.

                </div>

            </div>

            <div class="card">

                <div class="section-title">

                    Recent Expenses

                </div>

                <table class="expense-table">

                    <thead>

                    <tr>

                        <th>Title</th>
                        <th>Category</th>
                        <th>Date</th>
                        <th>Amount</th>

                    </tr>

                    </thead>

                    <tbody>

                    <c:forEach var="expense"
                               items="${recentExpenses}">

                        <tr>

                            <td>

                                    ${expense.title}

                            </td>

                            <td>

                                <div class="category">

                                    <div class="category-dot">

                                    </div>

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

                        </tr>

                    </c:forEach>

                    </tbody>

                </table>

            </div>

        </section>

    </main>

</div>

<div class="modal-overlay"
     id="budgetModal">

    <div class="modal">

        <div class="modal-header">

            <h3>

                Set Monthly Budget

            </h3>

            <button class="close-btn"
                    onclick="toggleBudgetModal()">

                ×

            </button>

        </div>

        <form onsubmit="saveBudget(event)">

            <div class="form-group">

                <label>

                    Monthly Budget

                </label>

                <input type="number"
                       id="budgetInput"
                       class="form-control"
                       placeholder="15000"
                       required>

            </div>

            <button type="submit"
                    class="submit-btn">

                Save Budget

            </button>

        </form>

    </div>

</div>

<script>

    const totalExpenses = Number('${totalExpenses}');
    const forecastAmount = Number('${predictedExpense}');
    const trendMultiplier = Number('${trendMultiplier}');
    const expenseCount = Number('${expenseCount}');

    const categoryData = {
        <c:forEach var="entry" items="${categoryMap}">
        '${entry.key}' : ${entry.value},
        </c:forEach>
    };

    const dailyTotals = [
        <c:forEach var="dt" items="${dailyTotals}" varStatus="s">
        ${dt}<c:if test="${!s.last}">,</c:if>
        </c:forEach>
    ];

    // ── Trend Graph ───────────────────────────────────────────

    function renderTrendGraph() {

        const svg = document.getElementById('trendSvg');

        // Strip leading zeros, keep one as origin
        const firstNonZero = dailyTotals.findIndex(function(v) { return v > 0; });
        const trimmed = firstNonZero <= 0
            ? dailyTotals
            : [0].concat(dailyTotals.slice(firstNonZero));

        const rawPoints = trimmed.length >= 2
            ? trimmed.concat([forecastAmount])
            : [0, totalExpenses * 0.4, totalExpenses, forecastAmount];

        const maxVal = Math.max.apply(null, rawPoints.concat([1]));
        const total  = rawPoints.length;

        // Map to SVG coords (viewBox 0 0 100 60)
        const coords = rawPoints.map(function(val, i) {
            var x = (i / (total - 1)) * 100;
            var y = 60 - (val / maxVal) * 54; // 54 range, 6 top padding
            return [parseFloat(x.toFixed(1)), parseFloat(y.toFixed(1))];
        });

        const ns = 'http://www.w3.org/2000/svg';

        // Smooth bezier path builder
        function makePath(pts) {
            return pts.reduce(function(acc, point, i) {
                var x = point[0], y = point[1];
                if (i === 0) return 'M ' + x + ' ' + y;
                var px = pts[i - 1][0], py = pts[i - 1][1];
                var cx1 = px + (x - px) / 2;
                var cx2 = x  - (x - px) / 2;
                return acc + ' C ' + cx1 + ' ' + py + ', ' + cx2 + ' ' + y + ', ' + x + ' ' + y;
            }, '');
        }

        const realCoords     = coords.slice(0, total - 1);
        const forecastCoords = coords.slice(-2);
        const allCoords      = coords;

        // Fill under full curve
        const fill = document.createElementNS(ns, 'path');
        fill.setAttribute('fill',   'rgba(17,24,39,0.06)');
        fill.setAttribute('stroke', 'none');
        fill.setAttribute('d',      makePath(allCoords) + ' L 100,60 L 0,60 Z');

        // Solid line — actual spend
        const line = document.createElementNS(ns, 'path');
        line.setAttribute('fill',         'none');
        line.setAttribute('stroke',       '#111827');
        line.setAttribute('stroke-width', '2');
        line.setAttribute('stroke-linecap', 'round');
        line.setAttribute('d',            makePath(realCoords));

        // Dashed line — forecast segment
        const dash = document.createElementNS(ns, 'path');
        dash.setAttribute('fill',             'none');
        dash.setAttribute('stroke',           '#111827');
        dash.setAttribute('stroke-width',     '1.5');
        dash.setAttribute('stroke-dasharray', '3,2');
        dash.setAttribute('stroke-linecap',   'round');
        dash.setAttribute('opacity',          '0.4');
        dash.setAttribute('d',                makePath(forecastCoords));

        // Dot at current spend (last real point)
        const cur = coords[total - 2];
        const dot = document.createElementNS(ns, 'circle');
        dot.setAttribute('cx',   cur[0]);
        dot.setAttribute('cy',   cur[1]);
        dot.setAttribute('r',    '2');
        dot.setAttribute('fill', '#111827');

        // Outer ring on dot
        const ring = document.createElementNS(ns, 'circle');
        ring.setAttribute('cx',            cur[0]);
        ring.setAttribute('cy',            cur[1]);
        ring.setAttribute('r',             '4');
        ring.setAttribute('fill',          'none');
        ring.setAttribute('stroke',        '#111827');
        ring.setAttribute('stroke-width',  '1');
        ring.setAttribute('opacity',       '0.2');

        svg.appendChild(fill);
        svg.appendChild(line);
        svg.appendChild(dash);
        svg.appendChild(ring);
        svg.appendChild(dot);
    }

    renderTrendGraph();

    // ── Suggestions ───────────────────────────────────────────

    const suggestionsContainer =
        document.getElementById('dynamicSuggestions');

    function createSuggestion(colorClass, title, description) {
        return '<div class="suggestion">' +
            '<div class="suggestion-dot ' + colorClass + '"></div>' +
            '<div>' +
            '<strong>' + title + '</strong>' +
            '<p>' + description + '</p>' +
            '</div>' +
            '</div>';
    }

    Object.entries(categoryData).forEach(function(entry) {
        var category = entry[0], amount = entry[1];
        var percentage = (amount / totalExpenses) * 100;

        if (category === 'Food' && percentage > 40) {
            suggestionsContainer.innerHTML +=
                createSuggestion(
                    'warn',
                    'Food expenses dominate your budget',
                    'Food accounts for over 40% of total monthly spending.'
                );
        }

        if (category === 'Entertainment') {
            suggestionsContainer.innerHTML +=
                createSuggestion(
                    'warn',
                    'Entertainment spending detected',
                    'Review discretionary expenses for potential savings.'
                );
        }
    });

    if (Object.keys(categoryData).length === 1) {
        suggestionsContainer.innerHTML +=
            createSuggestion(
                'info',
                'Limited category tracking',
                'Add expenses across more categories for deeper insights.'
            );
    }

    if (forecastAmount > totalExpenses * 2) {
        suggestionsContainer.innerHTML +=
            createSuggestion(
                'warn',
                'Spending accelerating',
                'Projected month-end expenses are significantly higher than current totals.'
            );
    }

    if (trendMultiplier > 1.2) {
        suggestionsContainer.innerHTML +=
            createSuggestion(
                'warn',
                'Expense growth increasing',
                'Recent entries show above-average spending velocity.'
            );
    }

    if (expenseCount <= 2) {
        suggestionsContainer.innerHTML +=
            createSuggestion(
                'info',
                'Prediction confidence limited',
                'Add more expense entries for stronger forecasting accuracy.'
            );
    }

    if (suggestionsContainer.innerHTML.trim() === '') {
        suggestionsContainer.innerHTML +=
            createSuggestion(
                'good',
                'Financial activity stable',
                'Current spending patterns appear balanced.'
            );
    }

    // ── Budget Modal ──────────────────────────────────────────

    function toggleBudgetModal() {
        const modal = document.getElementById('budgetModal');
        modal.style.display =
            modal.style.display === 'flex' ? 'none' : 'flex';
    }

    function saveBudget(event) {
        event.preventDefault();
        const value = document.getElementById('budgetInput').value;
        localStorage.setItem('monthlyBudget', value);
        updateBudgetDisplay();
        toggleBudgetModal();
    }

    function updateBudgetDisplay() {
        const savedBudget = localStorage.getItem('monthlyBudget');
        if (savedBudget) {
            const formatted = Number(savedBudget).toLocaleString('en-IN', {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            });
            document.getElementById('budgetDisplay').innerText =
                '₹' + formatted;

            const percent = Math.min(
                (totalExpenses / Number(savedBudget)) * 100, 100
            );
            document.getElementById('budgetPercent').innerText =
                percent.toFixed(0) + '%';
            document.getElementById('progressFill').style.width =
                percent + '%';
        }
    }

    const confidenceText = document.getElementById('confidenceText');
    if      (expenseCount <= 2) confidenceText.innerText = 'Low';
    else if (expenseCount <= 5) confidenceText.innerText = 'Moderate';
    else                        confidenceText.innerText = 'High';

    updateBudgetDisplay();

    window.onclick = function(event) {
        const modal = document.getElementById('budgetModal');
        if (event.target === modal) modal.style.display = 'none';
    }

</script>

</body>

</html>
