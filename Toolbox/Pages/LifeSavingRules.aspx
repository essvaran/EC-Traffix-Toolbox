<%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>

<html>
<head runat="server">

    <title>Life Saving Rules</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet" />

    <link href="<%= ResolveUrl("~/Styles/LifeSavingRules.css") %>?v=1"
        rel="stylesheet" />

</head>

<body>

    <form id="form1" runat="server">
        <div class="page-wrapper">

            <!-- Header -->

            <div class="top-header">

                <img src="../Images/site.png"
                    alt="EC Traffic Logo"
                    class="logo-image" />

                <h1 class="main-title">LIFE SAVING RULES</h1>

                <p class="sub-title">Please acknowledge all safety rules before entering the site.</p>

            </div>

            <!-- Rules Section -->

            <div class="rules-section">

                <!-- Rule 1 -->

                <div class="rule-card">

                    <div class="icon-container">
                        <img src="../Images/seatbelt.png" class="rule-icon" />
                    </div>

                    <div class="rule-content">
                        Seat belts must be worn
                    </div>

                </div>

                <!-- Rule 2 -->

                <div class="rule-card">

                    <div class="icon-container">
                        <img src="../Images/no-drinking.png" class="rule-icon" />
                    </div>

                    <div class="rule-content">
                        Drug and alcohol free workplace
                    </div>

                </div>

                <!-- Rule 3 -->

                <div class="rule-card">

                    <div class="icon-container">
                        <img src="../Images/no-phone.png" class="rule-icon" />
                    </div>

                    <div class="rule-content">
                        No phones while driving.<br />
                        No social media posts during work hours.
                    </div>

                </div>

                <!-- Rule 4 -->

                <div class="rule-card">

                    <div class="icon-container">
                        <img src="../Images/car.png" class="rule-icon" />
                    </div>

                    <div class="rule-content">
                        No work to be done in a live lane unless you have a spotter.
                    </div>

                </div>

                <!-- Rule 5 -->

                <div class="rule-card">

                    <div class="icon-container">
                        <img src="../Images/harness.png" class="rule-icon" />
                    </div>

                    <div class="rule-content">
                        Harness restraints must be worn and attached to anchor points when on the back of a truck.
                    </div>

                </div>

            </div>

            <!-- Acknowledgement -->

            <div class="acknowledge-container">

                <label class="acknowledge-box">

                    <input type="checkbox"
                        id="chkAcknowledge"
                        class="ack-checkbox" />

                    <span class="acknowledge-text">I acknowledge and agree to follow all Life Saving Rules.
                    </span>

                </label>

            </div>

            <!-- Sticky Bottom Button -->

            <div class="bottom-button-section">

                <button type="button"
                    id="btnContinue"
                    class="continue-btn">
                    Acknowledge & Continue
                </button>

            </div>

        </div>

    </form>

    <!-- JavaScript -->

   <script>

       (function () {

           var chk =
               document.getElementById(
                   "chkAcknowledge"
               );

           var btn =
               document.getElementById(
                   "btnContinue"
               );

           function updateButtonState() {

               btn.disabled =
                   !chk.checked;
           }

           updateButtonState();

           chk.addEventListener(
               "change",
               updateButtonState
           );

           window.addEventListener(
               "pageshow",
               function () {
                   chk.checked = false;
                   updateButtonState();
               }
           );

           btn.addEventListener(
               "click",
               function () {

                   if (!chk.checked)
                       return;

                   window.location.href =
                       "ToolboxForm.aspx";
               }
           );

       }());

   </script>

</body>
</html>
