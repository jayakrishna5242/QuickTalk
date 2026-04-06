<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>

<html>
<head>

<title>Search Users</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body class="container mt-5">

	<h3>Search Users</h3>

	<form method="get" action="searchUser">

		<input type="text" name="keyword" class="form-control mb-3"
			placeholder="Enter username">

		<button class="btn btn-primary">Search</button>

	</form>

	<hr>

	<c:forEach var="user" items="${users}">

		<div
			class="d-flex justify-content-between align-items-center border p-2">

			<span>${user.username}</span>

			<form action="addFriend" method="post">

				<input type="hidden" name="friendId" value="${user.id}">

				<button class="btn btn-success btn-sm">Add Friend</button>

			</form>

		</div>

	</c:forEach>

</body>
</html>