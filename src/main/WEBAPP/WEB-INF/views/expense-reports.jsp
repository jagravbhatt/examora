
<%@ include file="sidebar.jsp" %>

<div class="main-content">
    <h2 class="fw-bold">Expense Reports</h2>
    <p class="text-muted">Monthly and category-wise expense analysis</p>

    <div class="card-box">
        <form action="${pageContext.request.contextPath}/expenses/reports"
              method="get" class="row g-3">

            <div class="col-md-4">
                <label class="form-label">Month</label>
                <input type="month" name="month" class="form-control"
                       value="${selectedMonth}">
            </div>

            <div class="col-md-4">
                <label class="form-label">Category</label>
                <select name="category" class="form-select">
                    <option value="">All Categories</option>
                    <c:forEach items="${['Rent','Faculty Salary','Electricity','Internet','Marketing','Stationery','Software','Maintenance','Equipment','Travel','Food','Transport','Cleaning','Other']}" var="cat">
                        <option value="${cat}"
                            ${selectedCategory == cat ? 'selected' : ''}>${cat}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="col-md-4 d-flex align-items-end gap-2">
                <button class="btn btn-primary">Filter Report</button>
                <a href="${pageContext.request.contextPath}/expenses/reports"
                   class="btn btn-secondary">Reset</a>
            </div>
        </form>
    </div>

    <div class="row g-3">
        <div class="col-md-4">
            <div class="card-box">
                <p class="text-muted">Records</p>
                <h3>${recordCount}</h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-box">
                <p class="text-muted">Paid Expenses</p>
                <h3 class="text-success">
                    ₹<fmt:formatNumber value="${paidAmount}" minFractionDigits="2"/>
                </h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-box">
                <p class="text-muted">Pending Expenses</p>
                <h3 class="text-warning">
                    ₹<fmt:formatNumber value="${pendingAmount}" minFractionDigits="2"/>
                </h3>
            </div>
        </div>
    </div>

    <div class="card-box">
        <div class="d-flex justify-content-between flex-wrap gap-2">
            <h4 class="fw-bold">Expense Report</h4>
            <button onclick="window.print()" class="btn btn-outline-primary">
                Print Report
            </button>
        </div>

        <div class="table-responsive mt-3">
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Title</th>
                        <th>Category</th>
                        <th>Vendor</th>
                        <th>Amount</th>
                        <th>Payment Status</th>
                        <th>Approval Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${expenseList}" var="e">
                        <tr>
                            <td>${e.expenseDate}</td>
                            <td>${e.expenseTitle}</td>
                            <td>${e.category}</td>
                            <td>${e.vendorName}</td>
                            <td>₹<fmt:formatNumber value="${e.amount}" minFractionDigits="2"/></td>
                            <td>${e.paymentStatus}</td>
                            <td>${e.approvalStatus}</td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty expenseList}">
                        <tr>
                            <td colspan="7" class="text-center">No report data found.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <a href="${pageContext.request.contextPath}/expenses"
       class="btn btn-secondary">Back to Expenses</a>
</div>
</body>
</html>
