<%@ Page Language="C#" AutoEventWireup="false" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" />
    <title>Display Form | EC Traffic</title>
    <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
    <link href="<%= ResolveUrl("~/Styles/DisplayForm.css") %>?v=1"
        rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <!--HEADER -->
        <header class="df-header">
            <div class="df-header-inner">
                <img src="../Images/site.png" class="df-logo" alt="EC Traffic" />
                <div class="df-header-text">
                    <h1 class="df-title">EAST COAST TRAFFIC LIMITED</h1>
                    <p class="df-subtitle">HEALTH, SAFETY, ENVIRONMENTAL AND QUALITY PRESTART</p>
                </div>
            </div>
        </header>

        <!--MAIN-->
        <main class="df-main">

            <!-- JOB DETAILS ──────────────────────────────────── -->
            <div class="df-card" data-df-step="1">
                <div class="df-card-hdr">
                    <span>JOB DETAILS</span>
                </div>
                <div class="df-card-body">
                    <div class="df-field-grid df-grid-3">
                        <div class="df-field">
                            <span class="df-lbl">Job Number</span>
                            <div class="df-static">1000</div>
                        </div>
                        <div class="df-field">
                            <span class="df-lbl">Job Name</span>
                            <div class="df-static">Toolbox</div>
                        </div>
                        <div class="df-field">
                            <span class="df-lbl">Date</span>
                            <input type="text" id="txtDate" class="df-input df-input-ro" readonly />
                        </div>
                    </div>
                    <div class="df-field-grid df-grid-1">
                        <div class="df-field">
                            <span class="df-lbl">Site Location</span>
                            <div class="df-static">New Zealand</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- TRAFFIC MANAGEMENT ────────────────────────────── -->
            <div class="df-card" data-df-step="2">
                <div class="df-card-hdr">
                    <span>TRAFFIC MANAGEMENT</span>
                </div>
                <div class="df-card-body">
                    <div class="df-field-grid df-grid-2">
                        <div class="df-field">
                            <span class="df-lbl">STMS</span>
                            <input type="text" id="txtSTMS" class="df-input df-input-ro" readonly />
                        </div>
                        <div class="df-field">
                            <span class="df-lbl">Car No</span>
                            <div class="df-static">100000</div>
                        </div>
                        <div class="df-field">
                            <span class="df-lbl">RCA</span>
                            <input type="text" id="txtRCA" class="df-input" placeholder="Enter RCA..." />
                        </div>
                        <div class="df-field">
                            <span class="df-lbl">TMC</span>
                            <input type="text" id="txtTMC" class="df-input" placeholder="Enter TMC..." />
                        </div>
                    </div>
                </div>
            </div>

            <!-- EMERGENCIES ───────────────────────────────────── -->
            <div class="df-card" data-df-step="3">
                <div class="df-card-hdr">
                    <span>EMERGENCIES</span>
                </div>
                <div class="df-card-body">
                    <div class="df-field-grid df-grid-1">
                        <div class="df-emergency-wrap" id="emergencyWrap"></div>
                    </div>
                </div>
            </div>

            <!-- RISK ASSESSMENT MATRIX -->
            <div class="df-card  df-card-matrix">
                <div class="df-card-hdr">
                    <span>RISK ASSESSMENT MATRIX</span>
                </div>

                <div class="df-card-body">
                    <!-- DESKTOP MATRIX -->
                    <div class="df-matrix-desktop">

                        <table class="df-matrix-tbl">

                            <thead>
                                <tr>
                                    <th class="df-mx-head">Consequences/<br />
                                        Likelihood
                                    </th>

                                    <th class="df-mx-head">Insignificant<br />
                                        (1)
                                    </th>

                                    <th class="df-mx-head">Minor<br />
                                        (2)
                                    </th>

                                    <th class="df-mx-head">Moderate<br />
                                        (3)
                                    </th>

                                    <th class="df-mx-head">Major<br />
                                        (4)
                                    </th>

                                    <th class="df-mx-head">Catastrophic<br />
                                        (5)
                                    </th>
                                </tr>
                            </thead>

                            <tbody>

                                <tr>
                                    <td class="df-mx-row">Almost Certain (5)</td>
                                    <td class="df-moderate">Moderate (5)</td>
                                    <td class="df-high">High (10)</td>
                                    <td class="df-high">High (15)</td>
                                    <td class="df-extreme">Catastrophic (20)</td>
                                    <td class="df-extreme">Catastrophic (25)</td>
                                </tr>

                                <tr>
                                    <td class="df-mx-row">Likely (4)</td>

                                    <td class="df-moderate">Moderate (4)</td>
                                    <td class="df-moderate">Moderate (8)</td>
                                    <td class="df-high">High (12)</td>
                                    <td class="df-extreme">Catastrophic (16)</td>
                                    <td class="df-extreme">Catastrophic (20)</td>
                                </tr>

                                <tr>
                                    <td class="df-mx-row">Possible (3)</td>

                                    <td class="df-low">Low (3)</td>
                                    <td class="df-moderate">Moderate (6)</td>
                                    <td class="df-moderate">Moderate (9)</td>
                                    <td class="df-high">High (12)</td>
                                    <td class="df-high">High (15)</td>
                                </tr>

                                <tr>
                                    <td class="df-mx-row">Unlikely (2)</td>

                                    <td class="df-low">Low (2)</td>
                                    <td class="df-moderate">Moderate (4)</td>
                                    <td class="df-moderate">Moderate (6)</td>
                                    <td class="df-moderate">Moderate (8)</td>
                                    <td class="df-high">High (10)</td>
                                </tr>

                                <tr>
                                    <td class="df-mx-row">Rare (1)</td>

                                    <td class="df-low">Low (1)</td>
                                    <td class="df-low">Low (2)</td>
                                    <td class="df-low">Low (3)</td>
                                    <td class="df-moderate">Moderate (4)</td>
                                    <td class="df-moderate">Moderate (5)</td>
                                </tr>

                            </tbody>

                        </table>

                    </div>

                </div>
            </div>


            <!-- MOBILE FLOATING MATRIX BUTTON -->
            <!-- MATRIX OVERLAY -->
            <div class="df-matrix-overlay"
                id="matrixOverlay">
            </div>
            <div class="df-floating-matrix">

                <!-- FLOATING BUTTON -->
                <button type="button"
                    class="df-floating-btn"
                    id="matrixToggleBtn">
                    &#9888;

   
                </button>

                <!-- FLOATING PANEL -->
                <div class="df-floating-panel"
                    id="matrixPanel">

                    <div class="df-floating-panel-inner">

                        <table class="df-matrix-tbl">

                            <thead>
                                <tr>
                                    <th class="df-mx-head">Consequences/<br />
                                        Likelihood
                                    </th>

                                    <th class="df-mx-head">Insignificant<br />
                                        (1)
                                    </th>

                                    <th class="df-mx-head">Minor<br />
                                        (2)
                                    </th>

                                    <th class="df-mx-head">Moderate<br />
                                        (3)
                                    </th>

                                    <th class="df-mx-head">Major<br />
                                        (4)
                                    </th>

                                    <th class="df-mx-head">Catastrophic<br />
                                        (5)
                                    </th>
                                </tr>
                            </thead>

                            <tbody>

                                <tr>
                                    <td class="df-mx-row">Almost Certain (5)</td>

                                    <td class="df-moderate">Moderate (5)</td>
                                    <td class="df-high">High (10)</td>
                                    <td class="df-high">High (15)</td>
                                    <td class="df-extreme">Catastrophic (20)</td>
                                    <td class="df-extreme">Catastrophic (25)</td>
                                </tr>

                                <tr>
                                    <td class="df-mx-row">Likely (4)</td>

                                    <td class="df-moderate">Moderate (4)</td>
                                    <td class="df-moderate">Moderate (8)</td>
                                    <td class="df-high">High (12)</td>
                                    <td class="df-extreme">Catastrophic (16)</td>
                                    <td class="df-extreme">Catastrophic (20)</td>
                                </tr>

                                <tr>
                                    <td class="df-mx-row">Possible (3)</td>

                                    <td class="df-low">Low (3)</td>
                                    <td class="df-moderate">Moderate (6)</td>
                                    <td class="df-moderate">Moderate (9)</td>
                                    <td class="df-high">High (12)</td>
                                    <td class="df-high">High (15)</td>
                                </tr>

                                <tr>
                                    <td class="df-mx-row">Unlikely (2)</td>

                                    <td class="df-low">Low (2)</td>
                                    <td class="df-moderate">Moderate (4)</td>
                                    <td class="df-moderate">Moderate (6)</td>
                                    <td class="df-moderate">Moderate (8)</td>
                                    <td class="df-high">High (10)</td>
                                </tr>

                                <tr>
                                    <td class="df-mx-row">Rare (1)</td>

                                    <td class="df-low">Low (1)</td>
                                    <td class="df-low">Low (2)</td>
                                    <td class="df-low">Low (3)</td>
                                    <td class="df-moderate">Moderate (4)</td>
                                    <td class="df-moderate">Moderate (5)</td>
                                </tr>

                            </tbody>

                        </table>

                    </div>

                </div>

            </div>



            <!-- HAZARDS AND CONTROLS ──────────────────────────── -->
            <div class="df-card" data-df-step="4">
                <div class="df-card-hdr">
                    <span>HAZARDS AND CONTROLS</span>
                </div>
                <div class="df-card-body">
                    <p class="df-section-note">All personnel on site must be inducted with the following hazards and controls.</p>

                    <!-- TABLE (desktop) / mobile CSS converts rows to cards -->
                    <div class="df-hazard-table-wrap">
                        <table class="df-hazard-tbl" id="hazardTable">
                            <thead>
                                <tr>
                                    <th>Hazards Identified</th>
                                    <th>Risk Rating</th>
                                    <th>Controls</th>
                                    <th>Control Rating</th>
                                </tr>
                            </thead>
                            <tbody id="hazardBody"></tbody>
                        </table>
                    </div>

                    <!-- ACTION BUTTONS -->
                    <div class="df-hazard-actions">

    <button type="button"
        class="df-add-btn df-btn-add-haz"
        onclick="hazMod.addRow()">
        + ADD HAZARD
    </button>

    <button type="button"
        class="df-add-btn df-btn-other-haz"
        id="btnOtherHazard"
        onclick="hazMod.toggleOther()">
        + OTHER HAZARD
    </button>

</div>

<!-- OTHER HAZARD PANEL -->

<div class="df-other-haz-panel"
    id="otherHazPanel">

    <input type="text"
        id="customHazInp"
        class="df-table-inp df-custom-haz-inp"
        placeholder="Enter new hazard..."
        onkeydown="if(event.key==='Enter') hazMod.confirmOther()" />

    <button type="button"
        class="df-add-btn df-btn-confirm-haz"
        onclick="hazMod.confirmOther()">
        ADD
    </button>

    <div class="df-haz-err-msg"
        id="hazErrMsg">
    </div>

</div>

                </div>
            </div>

            <!-- SITE COMPLIANCE CHECKLIST ─────────────────────── -->
            <div class="df-card" data-df-step="5">
                <div class="df-card-hdr">
                    <span>SITE COMPLIANCE CHECKLIST</span>
                </div>
                <div class="df-card-body">
                    <div class="df-check-grid">

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Sign Visibility</span>
                        </label>

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Longitudinal Safety Zone</span>
                        </label>

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Lane Width</span>
                        </label>

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Warning Distance</span>
                        </label>

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Lateral Safety Zone</span>
                        </label>

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Appropriate TSL</span>
                        </label>

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Sign and Cone Spacing</span>
                        </label>

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Taper Length</span>
                        </label>

                        <label class="df-check-item">
                            <span class="df-ci-box"><span class="df-ci-tick">&#10004;</span></span>
                            <input type="checkbox" class="df-ci-native" />
                            <span class="df-ci-label-txt">Sign and Cone Condition</span>
                        </label>

                    </div>
                </div>
            </div>

            <!-- BEFORE LEAVING SITE ───────────────────────────── -->
            <div class="df-card" data-df-step="6">
                <div class="df-card-hdr">
                    <span>BEFORE LEAVING SITE</span>
                </div>
                <div class="df-card-body">

                    <div class="df-question">
                        <div class="df-q-top">
                            <span class="df-q-text">Is this site being disestablished today?</span>
                            <div class="df-yn-wrap">
                                <label>
                                    <input type="checkbox" id="yesDis"
                                        onchange="toggleYN('yesDis','noDis','timeWrap',true)" />
                                    <span>YES</span>
                                </label>
                                <label>
                                    <input type="checkbox" id="noDis"
                                        onchange="toggleYN('noDis','yesDis','timeWrap',false)" />
                                    <span>NO</span>
                                </label>
                            </div>
                        </div>
                        <div class="df-time-wrap d-none" id="timeWrap">
                            <span class="df-time-lbl">Time of Dismantlement</span>
                            <input type="text" placeholder="HH" maxlength="2" class="df-time" />
                            <span class="df-time-sep">:</span>
                            <input type="text" placeholder="MM" maxlength="2" class="df-time" />
                            <select class="df-ampm">
                                <option>AM</option>
                                <option>PM</option>
                            </select>
                        </div>
                    </div>

                    <div class="df-question">
                        <div class="df-q-top">
                            <span class="df-q-text">Have all unnecessary TTM been removed?</span>
                            <div class="df-yn-wrap">
                                <label>
                                    <input type="checkbox" onchange="singleCheck(this,'ttm')" />
                                    <span>YES</span>
                                </label>
                                <label>
                                    <input type="checkbox" onchange="singleCheck(this,'ttm')" />
                                    <span>NO</span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="df-question">
                        <div class="df-q-top">
                            <span class="df-q-text">When applicable, is the TSL appropriate?</span>
                            <div class="df-yn-wrap">
                                <label>
                                    <input type="checkbox" onchange="singleCheck(this,'tsl')" />
                                    <span>YES</span>
                                </label>
                                <label>
                                    <input type="checkbox" onchange="singleCheck(this,'tsl')" />
                                    <span>NO</span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="df-question">
                        <div class="df-q-top">
                            <span class="df-q-text">Is the site in a safe condition?</span>
                            <div class="df-yn-wrap">
                                <label>
                                    <input type="checkbox" onchange="singleCheck(this,'safe')" />
                                    <span>YES</span>
                                </label>
                                <label>
                                    <input type="checkbox" onchange="singleCheck(this,'safe')" />
                                    <span>NO</span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="df-question df-question-last">
                        <div class="df-q-top">
                            <span class="df-q-text">Does the site need monitoring?</span>
                            <div class="df-yn-wrap">
                                <label>
                                    <input type="checkbox" onchange="singleCheck(this,'monitor')" />
                                    <span>YES</span>
                                </label>
                                <label>
                                    <input type="checkbox" onchange="singleCheck(this,'monitor')" />
                                    <span>NO</span>
                                </label>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

            <!-- COMPLETION ────────────────────────────────────── -->
            <div class="df-card" data-df-step="6">
                <div class="df-card-hdr">
                    <span>COMPLETION</span>
                </div>
                <div class="df-card-body">
                    <div class="df-field-grid df-grid-1">
                        <div class="df-field">
                            <span class="df-lbl">Completed By</span>
                            <input type="text" id="txtCompleted" class="df-input df-input-ro" readonly />
                        </div>
                        <div class="df-field">
                            <span class="df-lbl">Signature</span>
                            <div class="df-signature-box">
                                <div id="digitalSignature"
                                    class="df-digital-signature">
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- DESKTOP NAVIGATION ─────────────────────────────── -->
            <div class="df-nav-desktop">
                <button type="button" class="df-btn df-btn-prev" onclick="history.back()">PREV</button>
                <button type="button" class="df-btn df-btn-submit" onclick="goToSiteSignIn()">CONTINUE</button>
            </div>

        </main>

        <!-- MOBILE STICKY NAVIGATION ─────────────────────────── -->
        <nav class="df-nav-mobile" id="dfMobileNav">
            <button type="button" class="df-mnav-btn df-mnav-prev" id="dfBtnPrev" onclick="dfNavigate(-1)">PREV</button>
            <button type="button" class="df-mnav-btn df-mnav-submit" id="dfBtnNext" onclick="dfNavigate(1)">CONTINUE</button>
        </nav>

    </form>

    <script>
        (function () {
            'use strict';

            /* ── INIT ─────────────────────────────────────────── */
            var now = new Date();
            var pad = function (n) { return String(n).padStart(2, '0'); };
            document.getElementById('txtDate').value =
                pad(now.getDate()) + '/' + pad(now.getMonth() + 1) + '/' + now.getFullYear();

            document.getElementById('txtSTMS').value = 'Essvaran';
            document.getElementById('txtCompleted').value = 'Essvaran';
            document.getElementById("digitalSignature").innerText = 'Essvaran';

            loadEmergencyDetails();
            loadHazardsFromSession();
            /* ── COMPLIANCE CHECKBOX HIGHLIGHT ───────────────── */
            document.querySelectorAll('.df-check-item').forEach(function (item) {
                var cb = item.querySelector('.df-ci-native');
                if (!cb) return;
                cb.addEventListener('change', function () {
                    item.classList.toggle('is-checked', cb.checked);
                });
            });

            /* ── HAZARD MODULE ────────────────────────────────── */
            window.hazMod = (function () {
                var LS_KEY = 'df_custom_hazards';
                var DEFAULT_HAZARDS = [
                    'TRAFFIC',
                    'WEATHER',
                    'TRAFFIC MANAGEMENT',
                    'WEAR CORRECT WET WEATHER GEAR',
                    'GROUND CONDITIONS',
                    'ENSURE BREAKS ARE TAKEN, WATER TO HYDRATE',
                    'FATIGUE',
                    'BE AWARE OF YOUR FOOTING AND ALSO WHERE HEAVY MACHINERY IS PARKING'
                ];

                function getCustom() {
                    try { return JSON.parse(localStorage.getItem(LS_KEY) || '[]'); }
                    catch (e) { return []; }
                }

                function saveCustom(arr) {
                    localStorage.setItem(LS_KEY, JSON.stringify(arr));
                }

                function buildOptions(selectedVal) {
                    var all = DEFAULT_HAZARDS.concat(getCustom());
                    var html = '<option value="">Select Hazard</option>';
                    all.forEach(function (h) {
                        var sel = (h === selectedVal) ? ' selected' : '';
                        html += '<option value="' + h + '"' + sel + '>' + h + '</option>';
                    });
                    return html;
                }
                function normalizeHazard(name) {

                    return name         
                        .toLowerCase()
                        .replace(/\s+/g, ' ')
                        .trim();
                }
                function getAllSelectedHazards(excludeRow) {

                    var hazards = [];

                    document.querySelectorAll('#hazardBody tr')
                        .forEach(function (tr) {

                            if (excludeRow && tr === excludeRow) {
                                return;
                            }

                            var td =
                                tr.querySelector('.haz-name');

                            if (!td) return;

                            var txt =
                                normalizeHazard(
                                    td.textContent
                                );

                            if (txt) {
                                hazards.push(txt);
                            }
                        });

                    return hazards;
                }
                function updateAllDropdowns() {
                    document.querySelectorAll('.df-haz-sel').forEach(function (sel) {
                        var cur = sel.value;
                        sel.innerHTML = buildOptions(cur);
                    });
                }

                function updateEmptyState() {
                    var tbody = document.getElementById('hazardBody');
                    var empty = document.getElementById('hazardEmpty');
                    if (!empty) return;
                    empty.style.display = (tbody && tbody.rows.length === 0) ? 'block' : 'none';
                }

                function addRow() {

                    var tbody =
                        document.getElementById('hazardBody');

                    var tr =
                        document.createElement('tr');

                    tr.className = 'df-hrow--pending';

                    tr.innerHTML = `

                    <td class="haz-name"
                        data-label="Hazards Identified">

                        <select class="df-select df-haz-sel"
                            onchange="hazMod.onSelect(this)">

                            ${buildOptions()}

                        </select>

                    </td>

                    <td data-label="Risk Rating">

                        <select class="df-table-inp df-table-select df-inp-locked"
                            disabled>

                            <option value="" selected>
                                Risk Rating...
                            </option>

                            <option>Low</option>
                            <option>Moderate</option>
                            <option>High</option>
                            <option>Catastrophic</option>

                        </select>

                    </td>

                    <td data-label="Controls">

                        <input type="text"
                            class="df-table-inp df-inp-locked"
                            disabled
                            placeholder="Controls..." />

                    </td>

                    <td data-label="Control Rating">

                        <div class="df-control-wrap">

                            <select class="df-table-inp df-table-select df-inp-locked"
                                disabled>

                                <option value="" selected>
                                    Control Rating...
                                </option>

                                <option>Low</option>
                                <option>Moderate</option>
                                <option>High</option>
                                <option>Catastrophic</option>

                            </select>

                            <button type="button"
                                class="df-remove-btn"
                                onclick="hazMod.removeRow(this)">
                                 &#10005;
                            </button>

                        </div>

                    </td>`;

                    tbody.appendChild(tr);
                }

                function onSelect(sel) {

                    var val =
                        sel.value.trim();

                    if (!val) return;

                    var tr =
                        sel.closest('tr');

                    var normalized =
                        normalizeHazard(val);

                    var all =
                        getAllSelectedHazards(tr);

                    var duplicate =
                        all.includes(normalized);

                    if (duplicate) {

                        alert('Hazard already exists.');

                        sel.value = '';

                        return;
                    }

                    var td =
                        sel.closest('td');

                    td.innerHTML = val;

                    td.setAttribute(
                        'data-hazard',
                        normalized
                    );

                    tr.querySelectorAll('.df-inp-locked')
                        .forEach(function (inp) {

                            inp.disabled = false;

                            inp.classList.remove(
                                'df-inp-locked'
                            );
                        });

                    tr.className = 'df-hrow--active';
                }

                function removeRow(btn) {
                    btn.closest('tr').remove();
                    updateEmptyState();
                }

                function toggleOther() {
                    var panel = document.getElementById('otherHazPanel');
                    var btn = document.getElementById('btnOtherHazard');
                    var isOpen = panel.classList.toggle('df-panel-open');
                    btn.classList.toggle('df-btn-other-active', isOpen);
                    if (isOpen) {
                        document.getElementById('customHazInp').focus();
                        document.getElementById('hazErrMsg').textContent = '';
                    }
                }

                function confirmOther() {

                    var inp =
                        document.getElementById('customHazInp');

                    var err =
                        document.getElementById('hazErrMsg');

                    var name =
                        inp.value.trim();

                    err.textContent = '';

                    if (!name) {

                        err.textContent =
                            'Please enter a hazard name.';

                        return;
                    }

                    var existing =
                        getAllSelectedHazards();

                    if (
                        existing.includes(name.toLowerCase())
                    ) {

                        err.textContent =
                            'Hazard already exists.';

                        return;
                    }

                    var custom =
                        getCustom();

                    var alreadyCustom =
                        custom.some(function (h) {

                            return normalizeHazard(h) ===
                                normalizeHazard(name);
                        });

                    if (!alreadyCustom) {

                        custom.push(name);

                        saveCustom(custom);
                    }

                    updateAllDropdowns();

                    inp.value = '';

                    toggleOther();
                }

                window.addEventListener('storage', function (e) {
                    if (e.key === LS_KEY) updateAllDropdowns();
                });

                updateEmptyState();

                return {
                    addRow: addRow,
                    onSelect: onSelect,
                    removeRow: removeRow,
                    toggleOther: toggleOther,
                    confirmOther: confirmOther
                };
            }());

            /* ── YES / NO TOGGLE ──────────────────────────────── */
            window.toggleYN = function (current, other, target, show) {

                const currentEl =
                    document.getElementById(current);

                const otherEl =
                    document.getElementById(other);

                const targetEl =
                    document.getElementById(target);

                /* If current checkbox is checked */

                if (currentEl.checked) {

                    /* Uncheck opposite option */

                    otherEl.checked = false;

                    /* Show / hide target */

                    if (show) {
                        targetEl.classList.remove('d-none');
                    }
                    else {
                        targetEl.classList.add('d-none');
                    }
                }
                else {

                    /* Current checkbox was unchecked */

                    targetEl.classList.add('d-none');
                }
            };

            /* ── SINGLE CHECKBOX YES/NO ───────────────────────── */
            window.singleCheck = function (el, group) {
                var parent = el.closest('.df-yn-wrap');
                parent.querySelectorAll('input').forEach(function (x) {
                    if (x !== el) x.checked = false;
                });
            };
            // FLOATING MATRIX PANEL

            const matrixBtn =
                document.getElementById("matrixToggleBtn");

            const matrixPanel =
                document.getElementById("matrixPanel");

            const matrixOverlay =
                document.getElementById("matrixOverlay");

            if (matrixBtn && matrixPanel) {

                // OPEN / CLOSE

                matrixBtn.addEventListener("click", function (e) {

                    e.stopPropagation();

                    const isOpen =
                        matrixPanel.classList.toggle("show");

                    matrixOverlay.classList.toggle(
                        "show",
                        isOpen
                    );
                });

                // CLOSE WHEN CLICK OUTSIDE

                document.addEventListener("click", function (e) {

                    if (
                        !matrixPanel.contains(e.target) &&
                        !matrixBtn.contains(e.target)
                    ) {

                        matrixPanel.classList.remove("show");

                        matrixOverlay.classList.remove("show");
                    }
                });
            }

            /* ── MOBILE STEP NAVIGATION ─────────────────────── */
            var dfCurStep = 1;
            var DF_TOTAL = 6;

            function dfGetCards(step) {
                return document.querySelectorAll('.df-card[data-df-step="' + step + '"]');
            }

            function dfActivateStep(n) {
                dfCurStep = n;
                for (var s = 1; s <= DF_TOTAL; s++) {
                    var active = (s === n);
                    dfGetCards(s).forEach(function (card) {
                        card.classList.toggle('df-step-active', active);
                    });
                }
                var floatMatrix = document.querySelector('.df-floating-matrix');
                if (floatMatrix) floatMatrix.classList.toggle('df-float-show', n === 4);
                dfUpdateNav();
                window.scrollTo({ top: 0, behavior: 'smooth' });
            }

            function dfUpdateNav() {

                var prev =
                    document.getElementById('dfBtnPrev');

                var next =
                    document.getElementById('dfBtnNext');

                if (!prev || !next) return;

                prev.style.visibility = 'visible';

                next.textContent =
                    'CONTINUE';
            }

            window.dfNavigate = function (dir) {
                var next = dfCurStep + dir;
                if (next > DF_TOTAL) {
                    goToSiteSignIn();
                    return;
                }

                if (next < 1) { history.back(); return; }
                dfActivateStep(next);
            };

            if (window.innerWidth < 768) {

                const params =
                    new URLSearchParams(window.location.search);

                const step =
                    parseInt(params.get("step")) || 1;

                dfActivateStep(step);
            }
            function goToSiteSignIn() {

                window.location.href =
        '<%= ResolveUrl("~/Pages/SiteSignIn.aspx") %>';
}
            window.goToSiteSignIn = goToSiteSignIn;
            function loadEmergencyDetails() {

                const wrap =
                    document.getElementById("emergencyWrap");

                const safetyData =
                    JSON.parse(
                        sessionStorage.getItem('tb_safety') || '[]'
                    );

                const SAFETY_LABELS = {
                    safe_evac: 'EVACUATION POINTS',
                    safe_firstaid: 'WHERE THEY CAN FIND FIRST AID KITS AND FIRE EXTINGUISHERS',
                    safe_medical: 'CLOSEST MEDICAL CENTRE OR HOSPITAL',
                    safe_aider: 'WHO THE FIRST AIDER IS'
                };

                wrap.innerHTML = '';

                safetyData.forEach(function (item) {

                    // skip unchecked
                    if (!item.checked) return;

                    // skip RTs checkbox
                    if (item.id === 'safe_rts') return;

                    // skip empty values
                    if (!item.value || !item.value.trim()) return;

                    const label =
                        SAFETY_LABELS[item.id] || item.id;

                    const block =
                        document.createElement('div');

                    block.className = 'df-emergency-item';

                    block.innerHTML = `
            <div class="df-emergency-title">
                ${label}
            </div>

            <div class="df-emergency-box">
                ${item.value}
            </div>`;

                    wrap.appendChild(block);
                });
            }
            function loadHazardsFromSession() {

                const stored =
                    JSON.parse(sessionStorage.getItem('tb_hazards') || '{}');

                const HAZARD_LABELS = {
                    haz_traffic: 'TRAFFIC',
                    haz_weather: 'WEATHER',
                    haz_tm: 'TRAFFIC MANAGEMENT',
                    haz_wetgear: 'WEAR CORRECT WET WEATHER GEAR',
                    haz_fatigue: 'FATIGUE',
                    haz_ground: 'GROUND CONDITIONS',
                    haz_breaks: 'ENSURE BREAKS ARE TAKEN, WATER TO HYDRATE',
                    haz_footing: 'BE AWARE OF YOUR FOOTING AND ALSO WHERE HEAVY MACHINERY IS PARKING'
                };

                const tbody =
                    document.getElementById("hazardBody");

                tbody.innerHTML = "";

                const allHazards = [];

                (stored.selected || []).forEach(item => {

                    if (HAZARD_LABELS[item]) {

                        allHazards.push(
                            HAZARD_LABELS[item]
                        );

                    } else {

                        // custom selected hazard
                        allHazards.push(item);
                    }
                });

                allHazards.forEach(hazard => {

                    const row = document.createElement("tr");

                    row.innerHTML = `
                    <td class="haz-name"
                        data-hazard="${hazard.toLowerCase()}">
                        ${hazard}
                    </td>

                    <td data-label="Risk Rating">
                        <select class="df-table-inp df-table-select">
                            <option value="" selected>Risk Rating...</option>
                            <option>Low</option>
                            <option>Moderate</option>
                            <option>High</option>
                            <option>Catastrophic</option>
                        </select>
                    </td>

                    <td data-label="Controls">
                        <input type="text"
                            class="df-table-inp"
                            placeholder="Controls..." />
                    </td>

                    <td data-label="Control Rating">
                        <select class="df-table-inp df-table-select">
                            <option value="" selected>Control Rating...</option>
                            <option>Low</option>
                            <option>Moderate</option>
                            <option>High</option>
                            <option>Catastrophic</option>
                        </select>
                    </td>`;

                    tbody.appendChild(row);
                });
            }
        }());


    </script>
</body>
</html>
