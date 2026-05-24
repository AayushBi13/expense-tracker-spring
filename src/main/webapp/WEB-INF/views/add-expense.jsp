<%@ taglib prefix="form"
           uri="http://www.springframework.org/tags/form" %>

<html>

<body>

<h1>Add Expense</h1>

<form action="/expenses/save"
      method="post">

    <label>Title</label>

    <input type="text"
           name="title">

    <br><br>

    <label>Amount</label>

    <input type="number"
           step="0.01"
           name="amount">

    <br><br>

    <label>Category</label>

    <select name="category.id">

        <option value="1">Food</option>

        <option value="2">Travel</option>

        <option value="3">Shopping</option>

        <option value="4">Bills</option>

        <option value="5">Entertainment</option>

    </select>

    <br><br>

    <button type="submit">
        Save Expense
    </button>

</form>

</body>

</html>