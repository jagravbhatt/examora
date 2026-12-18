<!-- UPCOMING EXAMS -->
<div class="col-lg-7">

    <div class="section-card">

        <div class="d-flex justify-content-between mb-3">
            <strong>Upcoming Exams</strong>

            <a href="${pageContext.request.contextPath}/exams"
               class="view-all">
                View All
            </a>
        </div>

        <c:choose>

            <c:when test="${not empty upcomingExams}">

                <c:forEach var="exam" items="${upcomingExams}">

                    <div class="exam-item">

                        <div class="exam-name">
                            ${exam.examName}
                        </div>

                        <div class="exam-info">

                            <span class="tag">Created</span>

                            <span>
                                Subject: ${exam.subject}
                            </span>

                            <span class="ms-2">
                                Duration: ${exam.duration} minutes
                            </span>

                            <span class="ms-2">
                                Total Marks: ${exam.totalMarks}
                            </span>

                        </div>

                    </div>

                </c:forEach>

            </c:when>

            <c:otherwise>

                <div class="performer">
                    <i class="bi bi-calendar-x"></i>

                    <strong>No Exams Created</strong>

                    <small>
                        Create your first exam to see it here.
                    </small>

                    <a href="${pageContext.request.contextPath}/exam/new"
                       class="leaderboard-btn">
                        <i class="bi bi-plus-lg"></i>
                        Create New Exam
                    </a>
                </div>

            </c:otherwise>

        </c:choose>

    </div>

</div>