<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<html>

<body>

<h1>Expense Dashboard</h1>

<h3>Total Expenses:
    ${totalExpenses}</h3>

<h3>Total Entries:
    ${expenseCount}</h3>

<h3>Highest Expense:
    ${highestExpense}</h3>

<hr>

<h2>Recent Expenses</h2>

<table border="1">

    <tr>

        <th>Title</th>

        <th>Amount</th>

        <th>Category</th>

    </tr>

    <c:forEach var="expense"
               items="${recentExpenses}">

        <tr>

            <td>${expense.title}</td>

            <td>${expense.amount}</td>

            <td>${expense.category.name}</td>

        </tr>

    </c:forEach>

</table>

</body>

</html>