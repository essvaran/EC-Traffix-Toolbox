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

    <title>Mobile Operation</title>

    <link href="../Styles/MobileOperation.css"
        rel="stylesheet" />

</head>

<body>

    <form id="mobileOperationForm"
        runat="server">

        <!-- HEADER -->

        <header class="tb-header">

            <div class="tb-header-inner">

                <img src="../Images/site.png"
                    alt="Logo"
                    class="tb-logo" />

                <div>

                    <h1 class="tb-title">
                        MOBILE OPERATION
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

            <!-- OPERATION RECORD -->

            <div class="tb-card">

                <div class="tb-card-hdr">

                    <span class="tb-card-hdr-title">

                        OPERATION RECORD

                    </span>

                </div>

                <div class="tb-card-body">

                    <!-- WEB TABLE -->

                    <div class="tb-table-wrap">

                        <table class="tb-operation-table">

                            <thead>

                                <tr class="tb-main-head">

                                    <th colspan="3">

                                        AFFECTED ROAD ENVIRONMENT DETAILS

                                    </th>

                                    <th colspan="2">

                                        WORK ACTIVITY TIMING

                                    </th>

                                </tr>

                                <tr class="tb-sub-head">

                                    <th>
                                        AFFECTED ROAD NAMES
                                    </th>

                                    <th>
                                        WORKSITE START TIME
                                    </th>

                                    <th>
                                        WORKSITE END POINT
                                    </th>

                                    <th>
                                        START
                                    </th>

                                    <th>
                                        END
                                    </th>

                                </tr>

                            </thead>

                            <tbody id="operationTableBody">
                            </tbody>

                        </table>

                    </div>

                    <!-- MOBILE CARDS -->

                    <div id="mobileCards"
                        class="tb-mobile-cards">
                    </div>

                    <!-- ADD ROW -->

                    <div class="tb-add-row-wrap">

                        <button type="button"
                            class="tb-btn-add"
                            onclick="addOperationRow()">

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

        let operationRowId = 0;

        window.onload = function () {

            addOperationRow();
        };

        function addOperationRow() {

            operationRowId++;

            createDesktopRow(operationRowId);

            createMobileCard(operationRowId);
        }

        function createDesktopRow(id) {

            const tbody =
                document.getElementById(
                    "operationTableBody"
                );

            const tr =
                document.createElement("tr");

            tr.id =
                "desktop-row-" + id;

            tr.innerHTML = `

                <td>

                    <input type="text"
                        class="tb-input"
                        placeholder="Road Name" />

                </td>

                <td>

                    <input type="text"
                        class="tb-input"
                        placeholder="Start Point" />

                </td>

                <td>

                    <input type="text"
                        class="tb-input"
                        placeholder="End Point" />

                </td>

                <td>

                    <input type="time"
                        class="tb-input"
                        onclick="this.showPicker()" />

                </td>

                <td class="tb-last-cell">

                    <div class="tb-last-cell-wrap">

                        <input type="time"
                            class="tb-input"
                            onclick="this.showPicker()" />

                        <button type="button"
                            class="tb-delete-btn"
                            onclick="deleteRow(${id})">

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

                        AFFECTED ROAD NAMES

                    </label>

                    <input type="text"
                        class="tb-input"
                        placeholder="Road Name" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">

                        WORKSITE START POINT

                    </label>

                    <input type="text"
                        class="tb-input"
                        placeholder="Start Point" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">

                        WORKSITE END POINT

                    </label>

                    <input type="text"
                        class="tb-input"
                        placeholder="End Point" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">

                        START

                    </label>

                    <input type="time"
                        class="tb-input"
                        onclick="this.showPicker()" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">

                        END

                    </label>

                    <input type="time"
                        class="tb-input"
                        onclick="this.showPicker()" />

                </div>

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
                "SiteDetails.aspx?step=3";
        }

        function goNextPage() {

            window.location.href =
                "Checks.aspx";
        }

    </script>

</body>
</html>