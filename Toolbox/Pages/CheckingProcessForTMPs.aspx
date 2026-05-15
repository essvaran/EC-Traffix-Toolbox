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

    <title>Checking Process For TMPs
    </title>

    <link href="../Styles/CheckingProcessForTMPs.css"
        rel="stylesheet" />

</head>

<body>

    <form id="checkingTMPForm"
        runat="server">

        <!-- HEADER -->

        <header class="tb-header">

            <div class="tb-header-inner">

                <img src="../Images/site.png"
                    class="tb-logo"
                    alt="Logo" />

                <div>

                    <h1 class="tb-title">CHECKING PROCESS FOR GENERIC TMPS

                    </h1>

                    <p class="tb-subtitle">
                        East Coast Traffic Limited

                    </p>

                </div>

            </div>

        </header>

        <!-- MAIN -->

        <main class="tb-main">

            <!-- LOCATION DETAILS -->

            <div class="tb-card tb-location-desktop">

                <div class="tb-card-hdr">

                    <span class="tb-card-hdr-title">LOCATION DETAILS

                    </span>

                </div>

                <div class="tb-card-body">

                    <div class="tb-location-grid">

                        <div class="tb-field">

                            <label class="tb-label">
                                ROAD NAME

                            </label>

                            <div class="tb-view-box">
                                State Highway 1

                            </div>

                        </div>

                        <div class="tb-field">

                            <label class="tb-label">
                                HOUSE NUMBER / RPS

                            </label>

                            <div class="tb-view-box">
                                1200

                            </div>

                        </div>

                        <div class="tb-field">

                            <label class="tb-label">
                                GENERIC TMP REFERENCE NO

                            </label>

                            <div class="tb-view-box">
                                10000

                            </div>

                        </div>

                        <div class="tb-field">

                            <label class="tb-label">
                                TMD NO

                            </label>

                            <div class="tb-view-box">
                                5040

                            </div>

                        </div>

                        <div class="tb-field">

                            <label class="tb-label">
                                SUBURB

                            </label>

                            <div class="tb-view-box">
                                Auckland

                            </div>

                        </div>

                    </div>

                </div>

            </div>

            <!-- WEB TABLE -->

            <div class="tb-card tb-web-section">

                <div class="tb-card-hdr">

                    <span class="tb-card-hdr-title">CHECKING PROCESS

                    </span>

                </div>

                <div class="tb-card-body">

                    <div class="tb-table-wrap">

                        <table class="tb-check-table">

                            <thead>

                                <tr>

                                    <th>CATEGORY
                                    </th>

                                    <th>POINTS TO CONSIDER
                                    </th>

                                    <th>Y
                                    </th>

                                    <th>N
                                    </th>

                                    <th>COMMENT / MITIGATION
                                    </th>

                                </tr>

                            </thead>

                            <tbody>

                                <!-- ROAD LEVEL -->

                                <tr>

                                    <td class="tb-category">ROAD LEVEL
                                    </td>

                                    <td>Is this at the correct road level?
                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="roadlevel"
                                                class="tb-radio" />

                                        </label>

                                    </td>
                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="roadlevel"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td>

                                        <textarea
                                            class="tb-textarea"
                                            placeholder="Enter comments about road level"></textarea>

                                    </td>

                                </tr>

                                <!-- SHAPE -->

                                <tr>

                                    <td class="tb-category">SHAPE
                                    </td>

                                    <td>

                                        <ul class="tb-list">

                                            <li>Intersections
                                            </li>

                                            <li>Vertical Curves (hills)
                                            </li>

                                            <li>Horizontal Curves (corners)
                                            </li>

                                            <li>Sufficient advance warning
                                            </li>

                                        </ul>

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="shape"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="shape"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td>

                                        <textarea
                                            class="tb-textarea"
                                            placeholder="Enter comments about shape"></textarea>

                                    </td>

                                </tr>

                                <!-- DIRECTION -->

                                <tr>

                                    <td class="tb-category">DIRECTION AND PROTECTION
                                    </td>

                                    <td>

                                        <ul class="tb-list">

                                            <li>Sufficient length to place planned direction and protection
                                            </li>

                                            <li>Sufficient road width
                                            </li>

                                            <li>Adequate sight distance
                                            </li>

                                            <li>Sufficient room for traffic control
                                            </li>

                                        </ul>

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="direction"
                                                class="tb-radio" />

                                        </label>

                                    </td>
                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="direction"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td>

                                        <textarea
                                            class="tb-textarea"
                                            placeholder="Enter comments about direction and protection"></textarea>

                                    </td>

                                </tr>

                                <!-- SPEED -->

                                <tr>

                                    <td class="tb-category">PROPOSED SPEED RESTRICTIONS
                                    </td>

                                    <td>Is a TSL required?

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="speed"
                                                class="tb-radio" />

                                        </label>

                                    </td>
                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="speed"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td>

                                        <textarea
                                            class="tb-textarea"
                                            placeholder="Enter comments about Speed"></textarea>

                                    </td>

                                </tr>

                                <!-- PLANT -->

                                <tr>

                                    <td class="tb-category">PLANT AND EQUIPMENT
                                    </td>

                                    <td>Will your plant and equipment fit within working space?

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="plant"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="plant"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td>

                                        <textarea
                                            class="tb-textarea"
                                            placeholder="Enter comments about Plant"></textarea>

                                    </td>

                                </tr>

                                <!-- SAFETY -->

                                <tr>

                                    <td class="tb-category">PERSONAL SAFETY
                                    </td>

                                    <td>Are all workers able to carry out work safely?

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="safety"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="safety"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td>

                                        <textarea
                                            class="tb-textarea"
                                            placeholder="Enter comments about Safety"></textarea>

                                    </td>

                                </tr>

                                <!-- LAYOUT -->

                                <tr>

                                    <td class="tb-category">LAYOUT DIAGRAMS
                                    </td>

                                    <td>Does the diagram(s) match the written TMP?

                                    </td>
                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="layout"
                                                class="tb-radio" />

                                        </label>

                                    </td>

                                    <td class="tb-radio-cell">

                                        <label class="tb-radio-option">

                                            <input type="radio"
                                                name="layout"
                                                class="tb-radio" />

                                        </label>

                                    </td>
                                    <td>

                                        <textarea
                                            class="tb-textarea"
                                            placeholder="Enter comments about Layout"></textarea>

                                    </td>

                                </tr>

                            </tbody>

                        </table>

                    </div>

                </div>

            </div>

            <!-- MOBILE CARDS -->

            <div class="tb-mobile-section">

                <!-- MOBILE PAGE 1 -->

                <div class="tb-mobile-card active">

                    <div class="tb-card">

                        <div class="tb-card-hdr">

                            <span class="tb-card-hdr-title">LOCATION DETAILS

                            </span>

                        </div>

                        <div class="tb-card-body">

                            <div class="tb-location-grid">

                                <div class="tb-field">

                                    <label class="tb-label">
                                        ROAD NAME
                                    </label>

                                    <div class="tb-view-box">
                                        State Highway 1
                                    </div>

                                </div>

                                <div class="tb-field">

                                    <label class="tb-label">
                                        HOUSE NUMBER / RPS
                                    </label>

                                    <div class="tb-view-box">
                                        1200
                                    </div>

                                </div>

                                <div class="tb-field">

                                    <label class="tb-label">
                                        GENERIC TMP REFERENCE NO
                                    </label>

                                    <div class="tb-view-box">
                                        10000
                                    </div>

                                </div>

                                <div class="tb-field">

                                    <label class="tb-label">
                                        TMD NO
                                    </label>

                                    <div class="tb-view-box">
                                        5040
                                    </div>

                                </div>

                                <div class="tb-field">

                                    <label class="tb-label">
                                        SUBURB
                                    </label>

                                    <div class="tb-view-box">
                                        Auckland
                                    </div>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>

<!-- CARD 2 -->

<div class="tb-mobile-card">

    <div class="tb-mobile-category">
        ROAD LEVEL
    </div>

    <div class="tb-mobile-question">
        Is this at the correct road level?
    </div>

    <div class="tb-mobile-radio-wrap">

        <label class="tb-radio-option">

            <input type="radio"
                name="mroadlevel" />

            YES

        </label>

        <label class="tb-radio-option">

            <input type="radio"
                name="mroadlevel" />

            NO

        </label>

    </div>

    <div class="tb-error-msg">
        Please choose either Yes or No
    </div>

    <textarea
        class="tb-textarea"
        placeholder="Enter comments about road level..."></textarea>

</div>

                <!-- CARD 3 -->

                <div class="tb-mobile-card">

                    <div class="tb-mobile-category">
                        SHAPE

                    </div>

                    <ul class="tb-list">

                        <li>Intersections</li>

                        <li>Vertical Curves</li>

                        <li>Horizontal Curves</li>

                        <li>Sufficient advance warning</li>

                    </ul>

                    <div class="tb-mobile-radio-wrap">

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="mshape" />

                            YES

                        </label>

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="mshape" />

                            NO

                        </label>

                    </div>
                    <div class="tb-error-msg">
                        Please choose either Yes or No

                    </div>
                    <textarea
                        class="tb-textarea"
                        placeholder="Enter comments about intersections, curves, advance warning..."></textarea>

                </div>

                <!-- CARD 4 -->

                <div class="tb-mobile-card">

                    <div class="tb-mobile-category">
                        DIRECTION AND PROTECTION

                    </div>

                    <ul class="tb-list">

                        <li>Sufficient direction length</li>

                        <li>Sufficient width</li>

                        <li>Adequate sight distance</li>

                        <li>Room for traffic control</li>

                    </ul>

                    <div class="tb-mobile-radio-wrap">

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="mdirection" />

                            YES

                        </label>

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="mdirection" />

                            NO

                        </label>

                    </div>
                    <div class="tb-error-msg">
                        Please choose either Yes or No

                    </div>
                    <textarea
                        class="tb-textarea"
                        placeholder="Enter comments about direction, width, sight distance..."></textarea>

                </div>

                <!-- CARD 5 -->

                <div class="tb-mobile-card">

                    <div class="tb-mobile-category">
                        PROPOSED SPEED RESTRICTIONS

                    </div>

                    <div class="tb-mobile-question">
                        Is a TSL required?

                    </div>

                    <div class="tb-mobile-radio-wrap">

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="mspeed" />

                            YES

                        </label>

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="mspeed" />

                            NO

                        </label>

                    </div>
                    <div class="tb-error-msg">
                        Please choose either Yes or No

                    </div>
                    <textarea
                        class="tb-textarea"
                        placeholder="Enter comments about TSL requirements..."></textarea>

                </div>

                <!-- CARD 5 -->

<div class="tb-mobile-card">

    <div class="tb-mobile-category">
        PLANT AND EQUIPMENT
    </div>

    <div class="tb-mobile-question">
        Will equipment fit within working space?
    </div>

    <div class="tb-mobile-radio-wrap">

        <label class="tb-radio-option">

            <input type="radio"
                name="mplant" />

            YES

        </label>

        <label class="tb-radio-option">

            <input type="radio"
                name="mplant" />

            NO

        </label>

    </div>

    <div class="tb-error-msg">
        Please choose either Yes or No
    </div>

    <textarea
        class="tb-textarea"
        placeholder="Enter comments about plant and equipment fit..."></textarea>

</div>
                <!-- CARD 6 -->

                <div class="tb-mobile-card">

                    <div class="tb-mobile-category">
                        PERSONAL SAFETY
                    </div>

                    <div class="tb-mobile-question">
                        Are workers able to work safely?
                    </div>

                    <div class="tb-mobile-radio-wrap">

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="msafety" />

                            YES

                        </label>

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="msafety" />

                            NO

                        </label>

                    </div>

                    <div class="tb-error-msg">
                        Please choose either Yes or No
                    </div>

                    <textarea
                        class="tb-textarea"
                        placeholder="Enter comments about worker safety..."></textarea>

                </div>

                <!-- CARD 7 -->

                <div class="tb-mobile-card">

                    <div class="tb-mobile-category">
                        LAYOUT DIAGRAMS
                    </div>

                    <div class="tb-mobile-question">
                        Does diagram match written TMP?
                    </div>

                    <div class="tb-mobile-radio-wrap">

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="mlayout" />

                            YES

                        </label>

                        <label class="tb-radio-option">

                            <input type="radio"
                                name="mlayout" />

                            NO

                        </label>

                    </div>

                    <div class="tb-error-msg">
                        Please choose either Yes or No
                    </div>

                    <textarea
                        class="tb-textarea"
                        placeholder="Enter comments about layout diagrams matching TMP..."></textarea>

                </div>
                </div>
                <!-- WEB VALIDATION ERROR -->

                <div class="tb-web-error-banner" id="webValidationError">
                    Please answer all Yes / No questions before submitting.
                </div>

                <!-- WEB NAV -->

                <div class="tb-page-nav tb-web-nav">

                    <button type="button"
                        class="tb-btn tb-btn-prev"
                        onclick="goPrevPage()">
                        ← PREV

                    </button>

                    <button type="button"
                        class="tb-btn tb-btn-submit"
                        onclick="submitForm()">
                        SUBMIT

                    </button>

                </div>
        </main>

        <!-- MOBILE NAV -->

        <nav class="tb-mobile-nav">

            <button type="button"
                class="tb-mbtn tb-mbtn-prev"
                onclick="mobilePrev()">
                PREV

            </button>

            <button type="button"
                class="tb-mbtn tb-mbtn-continue"
                id="mobileContinueBtn"
                onclick="mobileContinue()">
                CONTINUE

            </button>

        </nav>

        <!-- TOAST -->

        <div class="tb-toast" id="successToast">
            <span class="tb-toast-icon">&#10003;</span>
            Form Submitted Successfully
        </div>

    </form>

    <script>

        var fromParam =
            new URLSearchParams(window.location.search).get('from');

        let currentCard = 0;

        const cards =
            document.querySelectorAll(
                ".tb-mobile-card"
            );

        showCard(0);

        function showCard(index) {

            cards.forEach(function (card) {

                card.classList.remove("active");
            });

            cards[index]
                .classList.add("active");

            const continueBtn =
                document.getElementById(
                    "mobileContinueBtn"
                );

            if (index === cards.length - 1) {

                continueBtn.innerText =
                    "SUBMIT";
            }
            else {

                continueBtn.innerText =
                    "CONTINUE";
            }

            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        function mobileContinue() {

            const current =
                cards[currentCard];

            const radios =
                current.querySelectorAll(
                    'input[type="radio"]'
                );

            const error =
                current.querySelector(
                    ".tb-error-msg"
                );

            if (radios.length > 0) {

                let selected = false;

                radios.forEach(function (radio) {

                    if (radio.checked) {
                        selected = true;
                    }
                });

                if (!selected) {

                    if (error) {
                        error.classList.add("show");
                    }

                    return;
                }
                else {

                    if (error) {
                        error.classList.remove("show");
                    }
                }
            }

            if (currentCard < cards.length - 1) {

                currentCard++;

                showCard(currentCard);
            }
            else {

                submitForm();
            }
        }

        function mobilePrev() {

            if (currentCard > 0) {

                currentCard--;

                showCard(currentCard);
            }
            else {

                goPrevPage();
            }
        }

        function goPrevPage() {

            if (fromParam === 'sitedetails') {

                window.location.href =
                    "SiteDetails.aspx?step=3";
            }
            else {

                window.location.href =
                    "Checks.aspx";
            }
        }

        function submitForm() {

            var webSection =
                document.querySelector('.tb-web-section');

            var isWebVisible =
                webSection &&
                window.getComputedStyle(webSection).display !== 'none';

            if (isWebVisible) {

                var groups =
                    ['roadlevel', 'shape', 'direction', 'speed', 'plant', 'safety', 'layout'];

                var hasError = false;

                groups.forEach(function (name) {

                    var radios =
                        document.querySelectorAll(
                            'input[type="radio"][name="' + name + '"]'
                        );

                    var selected =
                        Array.from(radios).some(function (r) { return r.checked; });

                    var row =
                        radios.length > 0
                            ? radios[0].closest('tr')
                            : null;

                    if (row) {

                        if (!selected) {

                            row.classList.add('tb-row-error');
                            hasError = true;
                        }
                        else {

                            row.classList.remove('tb-row-error');
                        }
                    }
                });

                var errBanner =
                    document.getElementById('webValidationError');

                if (hasError) {

                    if (errBanner) {
                        errBanner.classList.add('show');
                    }

                    return;
                }
                else {

                    if (errBanner) {
                        errBanner.classList.remove('show');
                    }
                }
            }

            var toast =
                document.getElementById("successToast");

            toast.classList.add("show");

            setTimeout(function () {

                toast.classList.remove("show");

            }, 2500);
        }

        /* =========================================
             REMOVE MOBILE ERROR ON RADIO SELECT
         ========================================= */

        document.querySelectorAll('.tb-mobile-card input[type="radio"]')
            .forEach(function (radio) {

                radio.addEventListener('change', function () {

                    const card =
                        this.closest('.tb-mobile-card');

                    const error =
                        card.querySelector('.tb-error-msg');

                    if (error) {
                        error.classList.remove('show');
                    }
                });
            });

        /* =========================================
           REMOVE WEB ROW ERROR ON RADIO SELECT
        ========================================= */

        document.querySelectorAll('.tb-web-section input[type="radio"]')
            .forEach(function (radio) {

                radio.addEventListener('change', function () {

                    const row =
                        this.closest('tr');

                    if (row) {
                        row.classList.remove('tb-row-error');
                    }

                    /* OPTIONAL:
                       Hide top banner if all answered */

                    const groups =
                        ['roadlevel', 'shape', 'direction', 'speed', 'plant', 'safety', 'layout'];

                    let hasError = false;

                    groups.forEach(function (name) {

                        const radios =
                            document.querySelectorAll(
                                'input[name="' + name + '"]'
                            );

                        const selected =
                            Array.from(radios)
                                .some(function (r) {
                                    return r.checked;
                                });

                        if (!selected) {
                            hasError = true;
                        }
                    });

                    const errBanner =
                        document.getElementById('webValidationError');

                    if (!hasError && errBanner) {
                        errBanner.classList.remove('show');
                    }
                });
            });

    </script>

</body>
</html>
