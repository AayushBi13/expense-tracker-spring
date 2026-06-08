<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Expense Tracker Dashboard</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@500;700&display=swap" rel="stylesheet">
    <style>
        *{margin:0;padding:0;box-sizing:border-box;}
        body{font-family:'Inter',sans-serif;background:#f5f5f4;color:#111827;}
        .layout{display:grid;grid-template-columns:230px 1fr;min-height:100vh;}
        .sidebar{
            background:#fafaf9;
            border-right:1px solid #e7e5e4;
            padding:30px 18px;

            display:flex;
            flex-direction:column;
        }
        .brand{display:flex;align-items:center;gap:10px;margin-bottom:42px;}
        .brand-logo{width:12px;height:12px;border-radius:50%;background:#111827;}
        .brand h2{font-size:19px;font-weight:700;}
        .nav{display:flex;flex-direction:column;gap:6px;}
        .nav a{text-decoration:none;color:#52525b;padding:13px 14px;border-radius:12px;transition:0.2s;font-weight:500;}
        .nav a:hover{background:white;}
        .nav .active{background:white;color:#111827;box-shadow:0 1px 2px rgba(0,0,0,0.04);}
        .sidebar-footer{
            margin-top:auto;
            display:flex;
            flex-direction:column;
            gap:10px;
        }

        .sidebar-footer form{
            margin:0;
        }

        .sidebar-btn{
            width:100%;
            border:none;
            background:white;
            border:1px solid #e7e5e4;
            border-radius:12px;
            padding:12px;
            cursor:pointer;
            font-weight:600;
            transition:.2s;
        }

        .sidebar-btn:hover{
            background:#f5f5f4;
        }

        .logout-sidebar-btn{
            color:#dc2626;
        }
        .main{padding:34px;}
        .topbar{display:flex;justify-content:space-between;align-items:center;margin-bottom:30px;}
        .topbar h1{font-size:34px;font-weight:700;letter-spacing:-1px;}
        .topbar p{margin-top:6px;color:#71717a;}
        .budget-btn{border:none;background:#111827;color:white;padding:13px 18px;border-radius:14px;font-weight:600;cursor:pointer;}
        .action-buttons{
            display:flex;
            align-items:center;
            gap:0;
        }

        .action-buttons form{
            margin:0;
        }

        .logout-btn{
            border:none;
            background:white;
            color:#dc2626;
            padding:13px 18px;
            border:1px solid #e7e5e4;
            border-left:none;
            border-radius:0 14px 14px 0;
            font-weight:600;
            cursor:pointer;
        }

        .budget-btn-group{
            border-radius:14px 0 0 14px !important;
        }
        .stats-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:18px;margin-bottom:24px;}
        .card{background:white;border:1px solid #e7e5e4;border-radius:20px;padding:24px;}
        .stat-card{display:flex;gap:14px;}
        .stat-line{width:4px;border-radius:999px;}
        .blue{background:#2563eb;}.green{background:#059669;}.red{background:#dc2626;}
        .warn{background:#d97706;}.good{background:#059669;}.info{background:#2563eb;}
        .stat-label{font-size:14px;color:#71717a;}
        .stat-value{margin-top:10px;font-size:30px;font-family:'JetBrains Mono',monospace;letter-spacing:-1px;}
        .grid-2{display:grid;grid-template-columns:1.1fr 1fr;gap:20px;margin-bottom:24px;}
        .section-title{font-size:18px;font-weight:600;margin-bottom:20px;}
        .forecast-grid{display:grid;grid-template-columns:1fr 1fr;gap:14px;margin-bottom:22px;}
        .forecast-box{border:1px solid #e7e5e4;border-radius:14px;padding:16px;}
        .forecast-box span{display:block;font-size:13px;color:#71717a;margin-bottom:10px;}
        .forecast-box strong{font-size:20px;font-family:'JetBrains Mono',monospace;}
        .budget-header{display:flex;justify-content:space-between;margin-bottom:12px;font-size:13px;color:#71717a;}
        .progress{width:100%;height:14px;background:#e5e7eb;border-radius:999px;overflow:hidden;margin-bottom:22px;}
        .progress-fill{height:100%;width:0%;background:linear-gradient(90deg,#111827,#374151);border-radius:999px;transition:width 0.7s ease;}
        .trend-live{display:flex;flex-direction:column;gap:18px;}
        .trend-stat{display:flex;justify-content:space-between;align-items:center;padding:15px 16px;border:1px solid #e7e5e4;border-radius:14px;}
        .trend-stat span{font-size:13px;color:#71717a;}
        .trend-stat strong{font-size:18px;font-family:'JetBrains Mono',monospace;}
        .trend-graph{border:1px solid #e7e5e4;border-radius:18px;padding:16px;background:white;}
        .trend-graph-legend{display:flex;gap:16px;margin-bottom:12px;font-size:12px;color:#71717a;}
        .trend-graph-legend span{display:flex;align-items:center;gap:5px;}
        .legend-line{width:22px;height:2px;background:#111827;display:inline-block;border-radius:2px;}
        .legend-dash{width:22px;height:0;border-top:2px dashed #a1a1aa;display:inline-block;}
        .chart-wrapper{position:relative;width:100%;height:180px;}
        .status-badge{display:inline-flex;align-items:center;gap:6px;padding:4px 10px;border-radius:999px;font-size:12px;font-weight:600;}
        .status-LOW{background:#dcfce7;color:#15803d;}
        .status-MEDIUM{background:#fef9c3;color:#a16207;}
        .status-HIGH{background:#fee2e2;color:#b91c1c;}
        .status-NO_BUDGET{background:#f1f5f9;color:#64748b;}
        .wma-row{display:flex;gap:10px;margin-top:14px;}
        .wma-box{flex:1;border:1px solid #e7e5e4;border-radius:12px;padding:12px 14px;text-align:center;}
        .wma-box span{display:block;font-size:11px;color:#a1a1aa;margin-bottom:6px;}
        .wma-box strong{font-size:14px;font-family:'JetBrains Mono',monospace;}
        .suggestion-grid{display:grid;grid-template-columns:1fr 1fr;gap:20px;margin-bottom:24px;}
        .suggestion{display:flex;gap:12px;margin-bottom:18px;}
        .suggestion-dot{width:10px;height:10px;border-radius:50%;margin-top:7px;flex-shrink:0;}
        .suggestion strong{display:block;margin-bottom:4px;font-size:14px;}
        .suggestion p{font-size:13px;color:#71717a;line-height:1.5;}
        .insight{border:1px solid #e7e5e4;border-radius:12px;padding:14px;margin-bottom:12px;line-height:1.6;color:#374151;font-size:14px;}
        .expense-table{width:100%;border-collapse:collapse;}
        .expense-table th{text-align:left;padding:16px 10px;color:#71717a;font-size:13px;border-bottom:1px solid #e7e5e4;}
        .expense-table td{padding:18px 10px;border-bottom:1px solid #f4f4f5;}
        .expense-table tr:hover{background:#fafafa;}
        .category{display:flex;align-items:center;gap:10px;}
        .category-dot{width:8px;height:8px;border-radius:50%;background:#2563eb;}
        .money{font-family:'JetBrains Mono',monospace;font-weight:600;}
        .modal-overlay{position:fixed;inset:0;background:rgba(0,0,0,0.25);display:none;align-items:center;justify-content:center;}
        .modal{width:420px;background:white;border-radius:18px;padding:24px;border:1px solid #e7e5e4;}
        .modal-header{display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;}
        .close-btn{border:none;background:none;font-size:22px;cursor:pointer;}
        .form-group{margin-bottom:18px;}
        .form-group label{display:block;margin-bottom:8px;font-size:14px;font-weight:500;}
        .form-control{width:100%;padding:13px;border:1px solid #d4d4d8;border-radius:12px;font-family:'Inter',sans-serif;}
        .submit-btn{width:100%;border:none;background:#111827;color:white;padding:14px;border-radius:12px;font-weight:600;cursor:pointer;}
        @media(max-width:1100px){.stats-grid,.grid-2,.suggestion-grid{grid-template-columns:1fr;}}
        @media(max-width:768px){.layout{grid-template-columns:1fr;}.sidebar{display:none;}.main{padding:20px;}.topbar{flex-direction:column;align-items:flex-start;gap:18px;}}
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
            <a class="active" href="/dashboard">Dashboard</a>
            <a href="/expenses">Expenses</a>
        </div>

        <div class="sidebar-footer">

            <button
                    class="sidebar-btn"
                    onclick="toggleBudgetModal()">
                Set Budget
            </button>

            <form action="/logout" method="post">
                <button
                        type="submit"
                        class="sidebar-btn logout-sidebar-btn">
                    Logout
                </button>
            </form>

        </div>
    </aside>

    <main class="main">
            <div class="topbar">
                <div>
                    <h1>Financial Overview</h1>
                    <p>
                        Welcome back,
                        <strong>${user.name}</strong>
                        · Monitor spending, forecasts and budgeting insights.
                    </p>
                </div>
            </div>

        <section class="stats-grid">
            <div class="card stat-card">
                <div class="stat-line blue"></div>
                <div>
                    <div class="stat-label">Total Expenses</div>
                    <div class="stat-value">₹<fmt:formatNumber value="${totalExpenses}" minFractionDigits="2" maxFractionDigits="2"/></div>
                </div>
            </div>
            <div class="card stat-card">
                <div class="stat-line green"></div>
                <div>
                    <div class="stat-label">Total Entries</div>
                    <div class="stat-value">${expenseCount}</div>
                </div>
            </div>
            <div class="card stat-card">
                <div class="stat-line red"></div>
                <div>
                    <div class="stat-label">Highest Expense</div>
                    <div class="stat-value">₹<fmt:formatNumber value="${highestExpense}" minFractionDigits="2" maxFractionDigits="2"/></div>
                </div>
            </div>
        </section>

        <section class="grid-2">
            <div class="card">
                <div class="section-title">Forecast Overview</div>
                <div class="forecast-grid">
                    <div class="forecast-box">
                        <span>Current Month Spend</span>
                        <strong>₹<fmt:formatNumber value="${currentMonthSpend}" minFractionDigits="2" maxFractionDigits="2"/></strong>
                    </div>
                    <div class="forecast-box">
                        <span>Forecasted Month-End</span>
                        <strong>₹<fmt:formatNumber value="${forecastedMonthEndSpend}" minFractionDigits="2" maxFractionDigits="2"/></strong>
                    </div>
                    <div class="forecast-box">
                        <span>Weighted Daily Spend</span>
                        <strong>₹<fmt:formatNumber value="${weightedDailySpend}" minFractionDigits="2" maxFractionDigits="2"/></strong>
                    </div>
                    <div class="forecast-box">
                        <span>Remaining Days</span>
                        <strong>${remainingDaysInMonth}</strong>
                    </div>
                </div>

                <div class="wma-row">
                    <div class="wma-box">
                        <span>7-day avg</span>
                        <strong>₹<fmt:formatNumber value="${avg7Days}" minFractionDigits="2" maxFractionDigits="2"/></strong>
                    </div>
                    <div class="wma-box">
                        <span>14-day avg</span>
                        <strong>₹<fmt:formatNumber value="${avg14Days}" minFractionDigits="2" maxFractionDigits="2"/></strong>
                    </div>
                    <div class="wma-box">
                        <span>30-day avg</span>
                        <strong>₹<fmt:formatNumber value="${avg30Days}" minFractionDigits="2" maxFractionDigits="2"/></strong>
                    </div>
                </div>

                <div style="margin-top:18px;">
                    <div class="budget-header">
                        <span>Budget Utilization</span>
                        <span id="budgetPercent">0%</span>
                    </div>
                    <div class="progress">
                        <div class="progress-fill" id="progressFill"></div>
                    </div>
                </div>

                <div class="trend-live">
                    <div class="trend-stat">
                        <span>Monthly Budget</span>
                        <strong id="budgetDisplay">
                            <c:choose>
                                <c:when test="${monthlyBudget > 0}">₹<fmt:formatNumber value="${monthlyBudget}" minFractionDigits="2" maxFractionDigits="2"/></c:when>
                                <c:otherwise>Not set</c:otherwise>
                            </c:choose>
                        </strong>
                    </div>
                    <div class="trend-stat">
                        <span>Forecast Status</span>
                        <strong>
                            <span class="status-badge status-${forecastStatus}">
                                <c:choose>
                                    <c:when test="${forecastStatus == 'LOW'}">✓ Within Budget</c:when>
                                    <c:when test="${forecastStatus == 'MEDIUM'}">⚠ Near Limit</c:when>
                                    <c:when test="${forecastStatus == 'HIGH'}">✗ Over Budget</c:when>
                                    <c:otherwise>— No Budget</c:otherwise>
                                </c:choose>
                            </span>
                        </strong>
                    </div>
                    <div class="trend-stat">
                        <span>Forecast Confidence</span>
                        <strong>${forecastConfidence}</strong>
                    </div>
                    <div class="trend-graph">
                        <div class="trend-graph-legend">
                            <span><span class="legend-line"></span> Actual</span>
                            <span><span class="legend-dash"></span> Forecast</span>
                        </div>
                        <div class="chart-wrapper">
                            <canvas id="trendChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="section-title">Suggestions</div>
                <div id="dynamicSuggestions"></div>
            </div>
        </section>

        <section class="suggestion-grid">
            <div class="card">
                <div class="section-title">Forecast Interpretation</div>
                <div class="insight">Forecast uses a <strong>Weighted Moving Average</strong>: 50% last 7 days · 30% last 14 days · 20% last 30 days.</div>
                <div class="insight">Sparse data (under 7 days) uses only the 7-day average with lower confidence. Accuracy improves as more entries are added.</div>
                <div class="insight">Budget utilization compares the <em>forecasted</em> month-end spend against your set budget — not just current spend.</div>
            </div>
            <div class="card">
                <div class="section-title">Recent Expenses</div>
                <table class="expense-table">
                    <thead>
                    <tr><th>Title</th><th>Category</th><th>Date</th><th>Amount</th></tr>
                    </thead>
                    <tbody>
                    <c:forEach var="expense" items="${recentExpenses}">
                        <tr>
                            <td>${expense.title}</td>
                            <td><div class="category"><div class="category-dot"></div>${expense.category.name}</div></td>
                            <td>${expense.date}</td>
                            <td class="money">₹<fmt:formatNumber value="${expense.amount}" minFractionDigits="2" maxFractionDigits="2"/></td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </section>
    </main>
</div>

<div class="modal-overlay" id="budgetModal">
    <div class="modal">
        <div class="modal-header">
            <h3>Set Monthly Budget</h3>
            <button class="close-btn" onclick="toggleBudgetModal()">×</button>
        </div>
        <form onsubmit="saveBudget(event)">
            <div class="form-group">
                <label>Monthly Budget (₹)</label>
                <input type="number" id="budgetInput" class="form-control" placeholder="15000" min="0" step="0.01" required>
            </div>
            <button type="submit" class="submit-btn">Save Budget</button>
        </form>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.js"></script>
<script>
    const totalExpenses           = Number('${totalExpenses}');
    const forecastedMonthEndSpend = Number('${forecastedMonthEndSpend}');
    const currentMonthSpend       = Number('${currentMonthSpend}');
    const expenseCount            = Number('${expenseCount}');
    const remainingDaysInMonth    = Number('${remainingDaysInMonth}');
    const forecastStatus          = '${forecastStatus}';
    const serverBudget            = Number('${monthlyBudget}');

    const categoryData = {
        <c:forEach var="entry" items="${categoryMap}">
        '${entry.key}': ${entry.value},
        </c:forEach>
    };

    const dailyTotals = [
        <c:forEach var="dt" items="${dailyTotals}" varStatus="s">
        ${dt}<c:if test="${!s.last}">,</c:if>
        </c:forEach>
    ];

    (function renderTrendGraph() {

        let actualPoints = [];
        let runningTotal = 0;

        dailyTotals.forEach(function(amount) {
            runningTotal += Number(amount);
            actualPoints.push(runningTotal);
        });

        if (actualPoints.length < 2) {
            actualPoints = [
                0,
                currentMonthSpend * 0.4,
                currentMonthSpend
            ];
        }

        const forecastPoints =
            remainingDaysInMonth > 0
                ? actualPoints.map(function(_, i) {
                    return i === actualPoints.length - 1
                        ? actualPoints[i]
                        : null;
                }).concat([forecastedMonthEndSpend])
                : [];

        const actualDataset = actualPoints.concat([
            remainingDaysInMonth > 0 ? null : undefined
        ]);

        const labels = actualPoints.map(function(_, i) {
            if (i === 0) return 'Day 1';
            if (i === actualPoints.length - 1) return 'Today';
            return 'Day ' + (i + 1);
        }).concat(
            remainingDaysInMonth > 0 ? ['Forecast'] : []
        );

        new Chart(document.getElementById('trendChart'), {
            type: 'line',
            data: {
                labels: labels,
                datasets: [
                    {
                        label: 'Actual',
                        data: actualDataset,
                        borderColor: '#111827',
                        borderWidth: 2,
                        backgroundColor: 'rgba(17,24,39,0.06)',
                        fill: true,
                        tension: 0.35,
                        pointRadius: actualDataset.map(function(_, i) {
                            return i === actualPoints.length - 1 ? 4 : 2;
                        }),
                        pointBackgroundColor: '#111827',
                        pointBorderColor: '#ffffff',
                        pointBorderWidth: 2
                    },
                    {
                        label: 'Forecast',
                        data: forecastPoints,
                        borderColor: '#111827',
                        borderWidth: 1.5,
                        borderDash: [5,4],
                        fill: false,
                        tension: 0.35,
                        pointRadius: forecastPoints.map(function(_, i) {
                            return i === forecastPoints.length - 1 ? 4 : 0;
                        }),
                        pointBackgroundColor: '#111827',
                        pointBorderColor: '#ffffff',
                        pointBorderWidth: 2
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                interaction: {
                    mode: 'index',
                    intersect: false
                },
                plugins: {
                    legend: {
                        display: false
                    },
                    tooltip: {
                        callbacks: {
                            label: function(ctx) {
                                if (ctx.parsed.y == null) return null;

                                return ctx.dataset.label +
                                    ': ₹' +
                                    Math.round(ctx.parsed.y)
                                        .toLocaleString('en-IN');
                            }
                        }
                    }
                },
                scales: {
                    x: {
                        ticks: {
                            maxTicksLimit: 6
                        }
                    },
                    y: {
                        ticks: {
                            callback: function(v) {
                                return '₹' +
                                    (v >= 1000
                                        ? (v / 1000).toFixed(1) + 'k'
                                        : v);
                            }
                        }
                    }
                }
            }
        });

    })();

    function updateBudgetDisplay(budget) {
        if (!budget || budget <= 0) return;
        document.getElementById('budgetDisplay').innerText = '₹' + budget.toLocaleString('en-IN', {minimumFractionDigits:2,maximumFractionDigits:2});
        var percent = Math.min((forecastedMonthEndSpend / budget) * 100, 100);
        document.getElementById('budgetPercent').innerText = percent.toFixed(0) + '%';
        document.getElementById('progressFill').style.width = percent + '%';
    }

    var activeBudget = serverBudget > 0 ? serverBudget : Number(localStorage.getItem('monthlyBudget') || 0);
    updateBudgetDisplay(activeBudget);

    function toggleBudgetModal() {
        var modal = document.getElementById('budgetModal');
        modal.style.display = modal.style.display === 'flex' ? 'none' : 'flex';
    }

    function saveBudget(event) {
        event.preventDefault();
        var value = document.getElementById('budgetInput').value;
        fetch('/budget', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ amount: value })
        }).then(function() {
            localStorage.setItem('monthlyBudget', value);
            updateBudgetDisplay(Number(value));
            toggleBudgetModal();
            window.location.reload();
        });
    }

    window.onclick = function(event) {
        var modal = document.getElementById('budgetModal');
        if (event.target === modal) modal.style.display = 'none';
    };

    var suggestionsContainer = document.getElementById('dynamicSuggestions');

    function createSuggestion(colorClass, title, description) {
        return '<div class="suggestion"><div class="suggestion-dot ' + colorClass + '"></div>' +
            '<div><strong>' + title + '</strong><p>' + description + '</p></div></div>';
    }

    Object.entries(categoryData).forEach(function(entry) {
        var category = entry[0], amount = entry[1];
        var pct = (amount / totalExpenses) * 100;
        if (category === 'Food' && pct > 40)
            suggestionsContainer.innerHTML += createSuggestion('warn', 'Food expenses dominate your budget', 'Food accounts for over 40% of total monthly spending.');
        if (category === 'Entertainment')
            suggestionsContainer.innerHTML += createSuggestion('warn', 'Entertainment spending detected', 'Review discretionary expenses for potential savings.');
    });

    if (forecastStatus === 'HIGH')
        suggestionsContainer.innerHTML += createSuggestion('warn', 'Forecast exceeds budget', 'At this spending rate you will exceed your monthly budget by more than 10%.');
    else if (forecastStatus === 'MEDIUM')
        suggestionsContainer.innerHTML += createSuggestion('warn', 'Forecast near budget limit', 'Projected month-end spend is within 10% of your budget.');

    if (expenseCount <= 2)
        suggestionsContainer.innerHTML += createSuggestion('info', 'Prediction confidence is low', 'Add more expense entries for a stronger WMA forecast.');

    if (suggestionsContainer.innerHTML.trim() === '')
        suggestionsContainer.innerHTML += createSuggestion('good', 'Financial activity stable', 'Current spending patterns appear balanced.');
</script>
</body>
</html>