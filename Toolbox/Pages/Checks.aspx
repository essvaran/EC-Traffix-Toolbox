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

    <title>Checks</title>

    <link href="../Styles/Checks.css"
        rel="stylesheet" />

</head>

<body>

    <form id="checksForm"
        runat="server">

        <!-- HEADER -->

        <header class="tb-header">

            <div class="tb-header-inner">

                <img src="../Images/site.png"
                    alt="Logo"
                    class="tb-logo" />

                <div>

                    <h1 class="tb-title">
                        CHECKS
                    </h1>

                    <p class="tb-subtitle">
                        East Coast Traffic Limited
                    </p>

                </div>

            </div>

        </header>

        <!-- MAIN -->

        <main class="tb-main">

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

            <!-- CHECKS -->

            <div class="tb-card">

                <div class="tb-card-hdr">

                    <span class="tb-card-hdr-title">

                        CHECKS
                        (MUST BE COMPLETED AND DOCUMENTED
                        AT LEAST EVERY 30 MINUTES)

                    </span>

                </div>

                <div class="tb-card-body">

                    <div class="tb-sub-heading">

                        MOBILE CLOSURE

                    </div>

                    <!-- WEB TABLE -->

                    <div class="tb-table-wrap">

                        <table class="tb-checks-table">

                            <thead>

                                <tr>

                                    <th>
                                        TIME
                                    </th>

                                    <th>
                                        DISTANCES BETWEEN VEHICLES MAINTAINED
                                    </th>

                                    <th>
                                        LATERAL POSITIONING OF VEHICLES MAINTAINED
                                    </th>

                                    <th>
                                        LAS/RD6/AWMS/VMS/HORIZONTAL ARROWBOARDS CONTINUE TO OPERATE CORRECTLY
                                    </th>

                                    <th>
                                        ROAD CLEAR AND AVAILABLE FOR PLANNED WORK
                                    </th>

                                    <th>
                                        STATIC EQUIPMENT MAINTAINED?
                                    </th>

                                    <th>
                                        SAFETY ZONES MAINTAINED?
                                    </th>

                                    <th>
                                        WORKING SPACE ADEQUATE AND MAINTAINED?
                                    </th>

                                </tr>

                            </thead>

                            <tbody id="checksTableBody">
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
                            onclick="addCheckRow()">

                            + ADD ROW

                        </button>

                    </div>

                </div>

            </div>

            <!-- DESKTOP NAV -->

            <div class="tb-page-nav">

                <button type="button"
                    class="tb-btn tb-btn-prev"
                    onclick="goPrevPage()">

                    PREV

                </button>

                <button type="button"
                    class="tb-btn tb-btn-next"
                    onclick="goNextPage()">

                    CONTINUE

                </button>

            </div>

        </main>

        <!-- MOBILE NAV -->

        <nav class="tb-mobile-nav">

            <button type="button"
                class="tb-mbtn tb-mbtn-prev"
                onclick="goPrevPage()">

                PREV

            </button>

            <button type="button"
                class="tb-mbtn tb-mbtn-next"
                onclick="goNextPage()">

                CONTINUE

            </button>

        </nav>

    </form>

    <script>

        let checkRowId = 0;

        window.onload = function () {

            addCheckRow();
        };

        function addCheckRow() {

            checkRowId++;

            createDesktopRow(checkRowId);

            createMobileCard(checkRowId);
        }

        function createDesktopRow(id) {

            const tbody =
                document.getElementById(
                    "checksTableBody"
                );

            const tr =
                document.createElement("tr");

            tr.id =
                "desktop-row-" + id;

            tr.innerHTML = `

                <td>

                    <input type="time"
                        class="tb-input"
                        onclick="this.showPicker()" />

                </td>

                <td class="tb-check-cell" onclick="toggleCheckbox(this)">

                    <input type="checkbox"
                        class="tb-checkbox"
                         onclick="event.stopPropagation()"/>

                </td>

                <td class="tb-check-cell" onclick="toggleCheckbox(this)">

                    <input type="checkbox"
                        class="tb-checkbox"
                         onclick="event.stopPropagation()"/>

                </td>

                <td class="tb-check-cell" onclick="toggleCheckbox(this)">

                    <input type="checkbox"
                        class="tb-checkbox"
                         onclick="event.stopPropagation()"/>

                </td>

                <td class="tb-check-cell" onclick="toggleCheckbox(this)">

                    <input type="checkbox"
                        class="tb-checkbox"
                         onclick="event.stopPropagation()"/>

                </td>

                <td class="tb-check-cell" onclick="toggleCheckbox(this)">

                    <input type="checkbox"
                        class="tb-checkbox"
                         onclick="event.stopPropagation()"/>

                </td>

                <td class="tb-check-cell" onclick="toggleCheckbox(this)">

                    <input type="checkbox"
                        class="tb-checkbox"
                         onclick="event.stopPropagation()"/>

                </td>

                <td class="tb-check-cell tb-last-cell"
                    onclick="toggleCheckbox(this)">

                    <div class="tb-last-cell-wrap">

                        <input type="checkbox"
                            class="tb-checkbox"
                            onclick="event.stopPropagation()" />

                        <button type="button"
                            class="tb-delete-btn"
                            onclick="event.stopPropagation(); deleteRow(${id})">

                            ✕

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

            const card =
                document.createElement("div");

            card.className =
                "tb-mobile-card";

            card.id =
                "mobile-row-" + id;

            card.innerHTML = `

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        TIME
                    </label>

                    <input type="time"
                        class="tb-input"
                        onclick="this.showPicker()" />

                </div>

                ${createCheckboxField("DISTANCES BETWEEN VEHICLES MAINTAINED")}

                ${createCheckboxField("LATERAL POSITIONING OF VEHICLES MAINTAINED")}

                ${createCheckboxField("LAS/RD6/AWMS/VMS/HORIZONTAL ARROWBOARDS CONTINUE TO OPERATE CORRECTLY")}

                ${createCheckboxField("ROAD CLEAR AND AVAILABLE FOR PLANNED WORK")}

                ${createCheckboxField("STATIC EQUIPMENT MAINTAINED?")}

                ${createCheckboxField("SAFETY ZONES MAINTAINED?")}

                ${createCheckboxField("WORKING SPACE ADEQUATE AND MAINTAINED?")}

                <div class="tb-delete-wrap">

                    <button type="button"
                        class="tb-delete-btn"
                        onclick="deleteRow(${id})">

                        ✕

                    </button>

                </div>
            `;

            container.appendChild(card);
        }
        function toggleCheckbox(cell) {

            const checkbox =
                cell.querySelector(".tb-checkbox");

            if (!checkbox) return;

            checkbox.checked =
                !checkbox.checked;
        }
        function createCheckboxField(label) {

            return `

                <div class="tb-mobile-field tb-mobile-field--check"
                    onclick="toggleCheckbox(this)">

                    <span class="tb-label tb-label--check">

                        ${label}

                    </span>

                    <input type="checkbox"
                        class="tb-checkbox"
                        onclick="event.stopPropagation()"/>

                </div>
            `;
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

        function goPrevPage() {

            window.location.href =
                "MobileOperation.aspx";
        }

        function goNextPage() {

            window.location.href =
                "CheckingProcessForTMPs.aspx";
        }

    </script>

</body>
</html>