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

    <title>Site Sign In</title>

   <link href="../Styles/SiteSignIn.css" rel="stylesheet" />

</head>

<body>

    <form id="siteSignForm" runat="server">

        <!-- HEADER -->
        <header class="tb-header">

            <div class="tb-header-inner">

                <img src="../Images/site.png"
                    alt="Logo"
                    class="tb-logo" />

                <div class="tb-header-text">

                    <h1 class="tb-title">
                        SITE SIGN IN
                    </h1>

                    <p class="tb-subtitle">
                        East Coast Traffic Limited
                    </p>

                </div>

            </div>

        </header>

        <!-- MAIN -->
        <main class="tb-main">

            <!-- CARD -->
            <div class="tb-card">

                <div class="tb-card-hdr">

                    <span class="tb-card-hdr-title">
                        CONTRACTOR SIGN IN
                    </span>

                </div>

                <div class="tb-card-body">


                    <!-- DESKTOP TABLE -->
                    <div class="tb-table-wrap">

                        <table class="tb-sign-table">

                            <thead>

                                <tr>

                                    <th>NAME</th>

                                    <th>COMPANY</th>

                                    <th>SIGNATURE</th>

                                </tr>

                            </thead>

                            <tbody id="signTableBody">
                            </tbody>

                        </table>

                    </div>

                    <!-- MOBILE CARDS -->
                    <div id="mobileCards"
                        class="tb-mobile-cards">
                    </div>

                </div>

            </div>
            
                    <!-- ADD ROW -->
                    <div class="tb-top-actions">

                        <button type="button"
                            class="tb-btn-add"
                            onclick="addRow()">

                            + ADD ROW

                        </button>

                    </div>
            <!-- DESKTOP NAV -->
            <div class="tb-nav-desktop">

                <button type="button"
                    class="tb-btn tb-btn-prev"
                    onclick="goPrevPage()">

                    PREVIOUS

                </button>

                <button type="button"
                    class="tb-btn tb-btn-next"
                    onclick="goNextPage()">

                    CONTINUE 

                </button>

            </div>

        </main>

        <!-- MOBILE NAV -->
        <nav class="tb-nav-mobile">

            <button type="button"
                class="tb-mnav-btn tb-mnav-prev"
                onclick="goPrevPage()">

                 PREV

            </button>

            <button type="button"
                class="tb-mnav-btn tb-mnav-next"
                onclick="goNextPage()">

                CONTINUE 

            </button>

        </nav>

    </form>

    <script>

        let rowId = 0;

        window.onload = function () {
            addRow();
        };

        function addRow() {

            rowId++;

            createDesktopRow(rowId);

            createMobileCard(rowId);
        }

        function createDesktopRow(id) {

            const tbody =
                document.getElementById("signTableBody");

            const tr =
                document.createElement("tr");

            tr.id = "desktop-row-" + id;

            tr.innerHTML = `

                <td>

                    <input type="text"
                        class="tb-input"
                        placeholder="Enter Name"
                        oninput="updateSignature(${id}, this.value)" />

                </td>

                <td>

                    <input type="text"
                        class="tb-input"
                        placeholder="Enter Company" />

                </td>

                <td>

                    <div class="tb-sign-cell-wrap">

                        <div class="tb-signature"
                            id="sign-desktop-${id}">

                            Signature Preview

                        </div>

                        <button type="button"
                            class="tb-delete-btn"
                            onclick="removeRow(${id})">

                            ✕

                        </button>

                    </div>

                </td>
            `;

            tbody.appendChild(tr);
        }

        function createMobileCard(id) {

            const container =
                document.getElementById("mobileCards");

            const card =
                document.createElement("div");

            card.className = "tb-mobile-card";

            card.id = "mobile-row-" + id;

            card.innerHTML = `

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        NAME
                    </label>

                    <input type="text"
                        class="tb-input"
                        placeholder="Enter Name"
                        oninput="updateSignature(${id}, this.value)" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        COMPANY
                    </label>

                    <input type="text"
                        class="tb-input"
                        placeholder="Enter Company" />

                </div>

                <div class="tb-mobile-field">

                    <label class="tb-label">
                        SIGNATURE
                    </label>

                    <div class="tb-signature"
                        id="sign-mobile-${id}">

                        Signature Preview

                    </div>

                </div>

                <div class="tb-mobile-delete-row">

                    <button type="button"
                        class="tb-delete-btn"
                        onclick="removeRow(${id})">

                        ✕

                    </button>

                </div>
            `;

            container.appendChild(card);
        }

        function updateSignature(id, value) {

            const text =
                value.trim() || "Signature Preview";

            const desktop =
                document.getElementById(
                    "sign-desktop-" + id
                );

            const mobile =
                document.getElementById(
                    "sign-mobile-" + id
                );

            if (desktop) {
                desktop.innerText = text;
            }

            if (mobile) {
                mobile.innerText = text;
            }
        }

        function removeRow(id) {

            const desktopRow =
                document.getElementById(
                    "desktop-row-" + id
                );

            const mobileRow =
                document.getElementById(
                    "mobile-row-" + id
                );

            if (desktopRow) {
                desktopRow.remove();
            }

            if (mobileRow) {
                mobileRow.remove();
            }
        }

        function goPrevPage() {

            if (window.innerWidth <= 767) {

                window.location.href =
                    "DisplayForm.aspx?step=6";
            }
            else {

                window.location.href =
                    "DisplayForm.aspx";
            }
        }

        function goNextPage() {

            window.location.href =
                "SiteDetails.aspx";
        }

    </script>

</body>
</html>