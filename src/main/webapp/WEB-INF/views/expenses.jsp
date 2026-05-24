<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<html>

<body>

<h1>All Expenses</h1>

<a href="/expenses/add">
    Add Expense
</a>

<br><br>

<table border="1">

    <tr>

        <th>ID</th>

        <th>Title</th>

        <th>Amount</th>

        <th>Category</th>

        <th>Action</th>

    </tr>

    <c:forEach var="expense"
               items="${expenses}">

        <tr>

            <td>${expense.id}</td>

            <td>${expense.title}</td>

            <td>${expense.amount}</td>

            <td>${expense.category.name}</td>

            <td>

                <a href="/expenses/delete/${expense.id}">
                    Delete
                </a>

            </td>

        </tr>

    </c:forEach>

</table>

</body>

</html>