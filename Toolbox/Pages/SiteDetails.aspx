<%@ Page Language="C#" AutoEventWireup="false" %>

<!DOCTYPE html>

<html lang="en">
<head>

    <meta charset="utf-8" />

    <meta name="viewport"
        content="width=device-width,
        initial-scale=1,
        maximum-scale=1,
        user-scalable=no" />

    <title>Site Details</title>

    <link href="../Styles/SiteDetails.css"
        rel="stylesheet" />

</head>

<body>

    <form id="siteDetailsForm"
        runat="server">

        <!-- HEADER -->
        <header class="tb-header">

            <div class="tb-header-inner">

                <img src="../Images/site.png"
                    alt="Logo"
                    class="tb-logo" />

                <div>

                    <h1 class="tb-title">
                        SITE DETAILS
                    </h1>

                    <p class="tb-subtitle">
                        East Coast Traffic Limited
                    </p>

                </div>

            </div>

        </header>

        <!-- MAIN -->
        <main class="tb-main">

            <!-- PAGE 1 -->
            <section class="tb-step-page active"
                id="step1">

                <!-- TMP -->
                <div class="tb-card">

                    <div class="tb-card-hdr">

                        <span class="tb-card-hdr-title">
                            TMP OR GENERIC PLAN REFERENCE
                        </span>

                    </div>

                    <div class="tb-card-body">

                        <div class="tb-ref-box">
                            10000
                        </div>

                    </div>

                </div>

                <!-- WORKING SPACE -->
                <div class="tb-card">

                    <div class="tb-card-hdr">

                        <span class="tb-card-hdr-title">
                            WORKING SPACE
                        </span>

                    </div>

                    <div class="tb-card-body">

                        <div class="tb-section-subtitle">
                            PERSON RESPONSIBLE FOR WORKING SPACE
                        </div>

                        <div class="tb-person-grid">

                            <div class="tb-view-field">

                                <label class="tb-label">
                                    NAME
                                </label>

                                <div class="tb-view-box">
                                    Essvaran
                                </div>

                            </div>

                            <div class="tb-view-field">

                                <label class="tb-label">
                                    SIGNATURE
                                </label>

                                <div class="tb-signature">
                                    Essvaran
                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </section>

            <!-- PAGE 2 -->
            <section class="tb-step-page"
                id="step2">

                <div class="tb-card">

                    <div class="tb-card-hdr">

                        <span class="tb-card-hdr-title">
                            TTM
                        </span>

                    </div>

                    <div class="tb-card-body">

                        <div class="tb-section-subtitle">
                            STMS IN CHARGE OF TTM
                        </div>

                        <div class="tb-ttm-grid">

                            <div class="tb-view-field">

                                <label class="tb-label">
                                    NAME
                                </label>

                                <div class="tb-view-box">
                                    Essvaran
                                </div>

                            </div>

                            <div class="tb-view-field">

                                <label class="tb-label">
                                    TTM ID NUMBER
                                </label>

                                <div class="tb-view-box">
                                    10000
                                </div>

                            </div>

                            <div class="tb-view-field">

                                <label class="tb-label">
                                    WARRANT EXPIRY DATE
                                </label>

                                <div class="tb-view-box">
                                    01/01/2030
                                </div>

                            </div>

                            <div class="tb-view-field">

                                <label class="tb-label">
                                    SIGNATURE
                                </label>

                                <div class="tb-signature">
                                    Essvaran
                                </div>

                            </div>

                            <div class="tb-view-field">

                                <label class="tb-label">
                                    TIME
                                </label>

                                <div class="tb-view-box"
                                    id="currentTime">
                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </section>

            <!-- PAGE 3 -->
            <section class="tb-step-page"
                id="step3">

                <div class="tb-card">

                    <div class="tb-card-hdr">

                        <span class="tb-card-hdr-title">
                            TEMPORARY SPEED LIMIT
                        </span>

                    </div>

                    <div class="tb-card-body">

                        <!-- WEB TABLE -->
                        <div class="tb-table-wrap">

                            <table class="tb-tsl-table">

                                <thead>

                                    <tr>

                                        <th>RPS / ADDRESS</th>

                                        <th>FROM</th>

                                        <th>TO</th>

                                        <th>TSL ACTION</th>

                                        <th>DATE</th>

                                        <th>TIME</th>

                                        <th>TSL SPEED</th>

                                        <th>LENGTH OF TSL (m)</th>

                                    </tr>

                                </thead>

                                <tbody id="tslTableBody">
                                </tbody>

                            </table>

                        </div>

                        <!-- MOBILE -->
                        <div id="mobileCards"
                            class="tb-mobile-cards">
                        </div>

                        <!-- ADD ROW -->
                        <div class="tb-add-row-wrap">

                            <button type="button"
                                class="tb-btn-add"
                                onclick="addTSLRow()">

                                + ADD ROW

                            </button>

                        </div>

                    </div>

                </div>

            </section>

            <!-- NAV -->
            <div class="tb-page-nav">

                <button type="button"
                    class="tb-btn tb-btn-prev"
                    onclick="prevPage()">

                    PREV

                </button>

                <button type="button"
                    class="tb-btn tb-btn-next"
                    onclick="nextPage()"
                    id="nextBtn">

                    CONTINUE

                </button>

            </div>

        </main>

        <!-- MOBILE NAV -->
        <nav class="tb-mobile-nav">

            <button type="button"
                class="tb-mbtn tb-mbtn-prev"
                onclick="prevPage()">

                PREV

            </button>

            <button type="button"
                class="tb-mbtn tb-mbtn-next"
                onclick="nextPage()"
                id="mobileNextBtn">

                CONTINUE 

            </button>

        </nav>

    </form>

    <!-- MOBILE OPERATION POPUP -->

<div class="tb-popup-overlay"
    id="mobileOperationPopup">

    <div class="tb-popup">

        <div class="tb-popup-icon">
            ?
        </div>

        <h3 class="tb-popup-title">
            Mobile Operation
        </h3>

        <p class="tb-popup-text">

            Does this work need
            mobile operation?

        </p>

        <div class="tb-popup-actions">

            <button type="button"
                class="tb-popup-btn tb-popup-no"
                onclick="handleMobileOperation(false)">

                No

            </button>

            <button type="button"
                class="tb-popup-btn tb-popup-yes"
                onclick="handleMobileOperation(true)">

                Yes

            </button>

        </div>

    </div>

</div>
    <script>

        let currentPage = 1;

        let tslRowId = 0;

        window.onload = function () {

            updateTime();

            addTSLRow();

            var params = new URLSearchParams(window.location.search);
            var step = parseInt(params.get('step'), 10);
            if (step >= 1 && step <= 3) {
                showPage(step);
            }
        };

        function updateTime() {

            const now = new Date();

            let hrs = now.getHours();
            let mins = now.getMinutes();

            mins = mins < 10
                ? "0" + mins
                : mins;

            const time =
                hrs + ":" + mins;

            document.getElementById(
                "currentTime"
            ).innerText = time;
        }

        function showPage(page) {

            document
                .querySelectorAll(".tb-step-page")
                .forEach(function (p) {

                    p.classList.remove("active");
                });

            document
                .getElementById("step" + page)
                .classList.add("active");

            currentPage = page;

            updateButtons();
        }

        function updateButtons() {

            const nextBtn =
                document.getElementById("nextBtn");

            const mobileNextBtn =
                document.getElementById("mobileNextBtn");

            if (currentPage === 3) {

                nextBtn.innerText =
                    "CONTINUE";

                mobileNextBtn.innerText =
                    "CONTINUE";

            }
            else {

                nextBtn.innerText =
                    "CONTINUE";

                mobileNextBtn.innerText =
                    "CONTINUE";
            }
        }
        function handleMobileOperation(isMobileOperation) {

            document
                .getElementById(
                    "mobileOperationPopup"
                )
                .classList.remove("show");

            if (isMobileOperation) {
                window.location.href =
                    "MobileOperation.aspx";
            }
            else {
                window.location.href =
                    "CheckingProcessForTMPs.aspx?from=sitedetails";
            }
        }

        document
            .getElementById("mobileOperationPopup")
            .addEventListener("click", function (e) {
                if (e.target === this) {
                    this.classList.remove("show");
                }
            });
        function nextPage() {

            if (currentPage < 3) {

                showPage(currentPage + 1);
            }
            else {

                document
                    .getElementById(
                        "mobileOperationPopup"
                    )
                    .classList.add("show");
            }
        }

        function prevPage() {

            if (currentPage > 1) {

                showPage(currentPage - 1);
            }
            else {

                window.location.href =
                    "SiteSignIn.aspx";
            }
        }

        function addTSLRow() {

            tslRowId++;

            createDesktopRow(tslRowId);

            createMobileCard(tslRowId);
        }

        function createDesktopRow(id) {

            const tbody =
                document.getElementById(
                    "tslTableBody"
                );

            const tr =
                document.createElement("tr");

            const today =
                new Date()
                    .toLocaleDateString();

            tr.id = "desktop-row-" + id;

            tr.innerHTML = `

                <td>
                    <input type="text"
                        class="tb-input"
                        placeholder="Enter RPS / Address" />
                </td>

                <td>
                    <input type="text"
                        class="tb-input"
                        placeholder="From" />
                </td>

                <td>
                    <input type="text"
                        class="tb-input"
                        placeholder="To" />
                </td>

                <td>
                    <div class="tb-view-box">
                        TSL Installed
                    </div>
                </td>

                <td>
                    <div class="tb-view-box">
                        ${today}
                    </div>
                </td>

                <td>
                    <input type="time"
                        class="tb-input"
                        onclick="this.showPicker()" />
                </td>

                <td>
                    <input type="number"
                        class="tb-input"
                        placeholder="Speed" />
                </td>

                <td>
                    <div class="tb-length-wrap">
                        <input type="number"
                            class="tb-input"
                            placeholder="Length" />
                        <button type="button"
                            class="tb-delete-btn"
                            onclick="deleteRow(${id})">
                            &#10005;
                        </button>
                    </div>
                </td>
            `;

            tbody.appendChild(tr);
        }

        function createMobileCard(id) {

            const container =
                document.getElementById(
                    "mobileCards"
                );

            const today =
                new Date()
                    .toLocaleDateString();

            const card =
                document.createElement("div");

            card.className =
                "tb-mobile-card";

            card.id =
                "mobile-row-" + id;

            card.innerHTML = `

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        RPS / ADDRESS
                    </label>

                    <input type="text"
                        class="tb-input"
                        placeholder="Enter Address" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        FROM
                    </label>

                    <input type="text"
                        class="tb-input"
                        placeholder="From" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        TO
                    </label>

                    <input type="text"
                        class="tb-input"
                        placeholder="To" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        TSL ACTION
                    </label>

                    <div class="tb-view-box">
                        TSL Installed
                    </div>

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        DATE
                    </label>

                    <div class="tb-view-box">
                        ${today}
                    </div>

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        TIME
                    </label>

                    <input type="time"
                        class="tb-input"
                        onclick="this.showPicker()" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        TSL SPEED
                    </label>

                    <input type="number"
                        class="tb-input"
                        placeholder="Speed" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        LENGTH OF TSL (m)
                    </label>

                    <input type="number"
                        class="tb-input"
                        placeholder="Length" />

                </div>

                <button type="button"
                    class="tb-delete-btn"
                    onclick="deleteRow(${id})">

                    &#10005;

                </button>
            `;

            container.appendChild(card);
        }

        function deleteRow(id) {

            const desktop =
                document.getElementById(
                    "desktop-row-" + id
                );

            const mobile =
                document.getElementById(
                    "mobile-row-" + id
                );

            if (desktop) {
                desktop.remove();
            }

            if (mobile) {
                mobile.remove();
            }
        }

    </script>

</body>
</html>