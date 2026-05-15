<%@ Page Language="C#" AutoEventWireup="false" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" />
    <title>Toolbox At Site | EC Traffic</title>
    <link href="../Styles/ToolboxForm.css" rel="stylesheet" />
</head>
<body>
    <form id="tbForm" runat="server">

        <!-- ══ HEADER -->
        <header class="tb-header">
            <div class="tb-header-inner">
                <img src="../Images/site.png" alt="EC Traffic Logo" class="tb-logo" />
                <div class="tb-header-text">
                    <h1 class="tb-title">TOOLBOX AT SITE</h1>
                    <p class="tb-subtitle">East Coast Traffic Limited</p>
                </div>
            </div>
        </header>

        <!-- ══ MAIN-->
        <main class="tb-main">

            <!-- SITE INFORMATION ─────────────────────────────── -->
            <div class="tb-card tb-site-card">
                <div class="tb-card-hdr">
                    <span class="tb-card-hdr-title">SITE INFORMATION</span>
                </div>
                <div class="tb-card-body">
                    <div class="tb-fields">
                        <div class="tb-field tb-field-name">
                            <label class="tb-label" for="txtName">NAME</label>
                            <input type="text" id="txtName" class="tb-input tb-input-ro" value="Essvaran" readonly />
                            <div class="tb-field-err" id="nameError">Please enter your name to continue.</div>
                        </div>
                        <div class="tb-field tb-field-date">
                            <label class="tb-label" for="txtDate">DATE</label>
                            <input type="text" id="txtDate" class="tb-input tb-input-ro" readonly />
                        </div>
                        <div class="tb-field tb-field-job">
                            <label class="tb-label" for="txtJobNo">JOB NO</label>
                            <input type="text" id="txtJobNo" class="tb-input tb-input-ro" value="1000" readonly />
                        </div>
                    </div>
                    <div class="tb-objective">
                        <span class="tb-obj-badge">OBJECTIVE</span>
                        <span class="tb-obj-text">TO ENSURE THE SAFETY OF ALL WORKERS INVOLVED ON SITE.</span>
                    </div>
                    <div class="tb-intro-checks">
                        <label class="tb-ci-lbl">
                            <input type="checkbox" id="chkIntroduce" class="tb-ci-inp tb-ci-chk" />
                            <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                            <span class="tb-ci-txt">INTRODUCE YOURSELF AND YOUR CREW</span>
                        </label>
                        <label class="tb-ci-lbl">
                            <input type="checkbox" id="chkTMP" class="tb-ci-inp tb-ci-chk" />
                            <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                            <span class="tb-ci-txt">TMP / CONTRACTOR MACHINERY</span>
                        </label>
                        <div class="tb-sec-err-msg" id="introErr"></div>

                    </div>
                </div>
            </div>

            <!-- ══ SECTION 1: GO OVER PERSONAL SAFETY ════════════ -->
            <div class="tb-section" data-section="1">
                <div class="tb-sec-hdr" onclick="handleSecClick(1)">
                    <div class="tb-sec-num">01</div>
                    <div class="tb-sec-ttl">GO OVER PERSONAL SAFETY</div>
                    <div class="tb-chevron" id="chev-1">&#8250;</div>
                </div>
                <div class="tb-sec-body" id="body-1">
                    <div class="tb-sec-inner">
                        <div class="tb-checklist">

                            <!-- EVACUATION POINTS — expandable -->
                            <div class="tb-ci tb-ci-full">
                                <div class="tb-ci-row">
                                    <label class="tb-ci-lbl">
                                        <input type="checkbox" name="s1" id="safe_evac" class="tb-ci-inp" />
                                        <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                        <span class="tb-ci-txt">EVACUATION POINTS</span>
                                    </label>
                                    <button type="button" class="tb-expand-toggle" data-target="evacExpand" onclick="tbToggleExpand('evacExpand',this)">&#9660;</button>
                                </div>
                                <div class="tb-expand" id="evacExpand">
                                    <div class="tb-expand-inner">
                                        <input type="text" id="evacLocation" class="tb-input tb-expand-inp  tb-disabled-input" disabled placeholder="Enter Evacuation Points..." />
                                        <div class="tb-field-err" id="evacErr">Please enter evacuation point.</div>
                                    </div>
                                </div>
                                <div class="tb-sec-err-msg tb-expand-msg" id="evacExpandMsg"></div>
                            </div>

                            <!-- WHERE FIRST AID KITS — expandable -->
                            <div class="tb-ci tb-ci-full">
                                <div class="tb-ci-row">
                                    <label class="tb-ci-lbl">
                                        <input type="checkbox" name="s1" id="safe_firstaid" class="tb-ci-inp" />
                                        <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                        <span class="tb-ci-txt">WHERE THEY CAN FIND FIRST AID KITS AND FIRE EXTINGUISHERS</span>
                                    </label>
                                    <button type="button" class="tb-expand-toggle" data-target="firstaidExpand" onclick="tbToggleExpand('firstaidExpand',this)">&#9660;</button>
                                </div>
                                <div class="tb-expand" id="firstaidExpand">
                                    <div class="tb-expand-inner">
                                        <input type="text" id="firstaidLocation" class="tb-input tb-expand-inp tb-disabled-input" placeholder="Enter first aid kit &amp; fire extinguisher location..." />
                                        <div class="tb-field-err" id="firstaidErr">Please enter first aid kit &amp; fire extinguisher location.</div>
                                    </div>
                                </div>
                                <div class="tb-sec-err-msg tb-expand-msg" id="firstaidExpandMsg"></div>
                            </div>

                            <!-- CLOSEST MEDICAL CENTRE — expandable -->
                            <div class="tb-ci tb-ci-full">
                                <div class="tb-ci-row">
                                    <label class="tb-ci-lbl">
                                        <input type="checkbox" name="s1" id="safe_medical" class="tb-ci-inp" />
                                        <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                        <span class="tb-ci-txt">CLOSEST MEDICAL CENTRE OR HOSPITAL</span>
                                    </label>
                                    <button type="button" class="tb-expand-toggle" data-target="medicalExpand" onclick="tbToggleExpand('medicalExpand',this)">&#9660;</button>
                                </div>
                                <div class="tb-expand" id="medicalExpand">
                                    <div class="tb-expand-inner">
                                        <input type="text" id="medicalLocation" class="tb-input tb-expand-inp tb-disabled-input" placeholder="Enter closest medical centre or hospital..." />
                                        <div class="tb-field-err" id="medicalErr">Please enter medical centre or hospital location.</div>
                                    </div>
                                </div>
                                <div class="tb-sec-err-msg tb-expand-msg" id="medicalExpandMsg"></div>
                            </div>
                            <!-- WHO THE FIRST AIDER IS — expandable -->
                            <div class="tb-ci tb-ci-full">
                                <div class="tb-ci-row">
                                    <label class="tb-ci-lbl">
                                        <input type="checkbox" name="s1" id="safe_aider" class="tb-ci-inp" />
                                        <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                        <span class="tb-ci-txt">WHO THE FIRST AIDER IS</span>
                                    </label>
                                    <button type="button" class="tb-expand-toggle" data-target="aiderExpand" onclick="tbToggleExpand('aiderExpand',this)">&#9660;</button>
                                </div>
                                <div class="tb-expand" id="aiderExpand">
                                    <div class="tb-expand-inner">
                                        <input type="text" id="aiderName" class="tb-input tb-expand-inp tb-disabled-input" placeholder="Enter first aider name..." />
                                        <div class="tb-field-err" id="aiderErr">Please enter the first aider's name.</div>
                                    </div>
                                </div>
                                <div class="tb-sec-err-msg tb-expand-msg" id="aiderExpandMsg"></div>
                            </div>
                            <!-- WE USE RTs — no expand -->
                            <div class="tb-ci tb-ci-full">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s1" id="safe_rts" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">WE USE RTs FOR EMERGENCY COMMS</span>
                                </label>
                            </div>

                        </div>
                        <div class="tb-sec-err-msg" id="secErr-1"></div>
                    </div>
                </div>
            </div>

            <!-- ══ SECTION 2: PPE ════════════════════════════════ -->
            <div class="tb-section" data-section="2">
                <div class="tb-sec-hdr" onclick="handleSecClick(2)">
                    <div class="tb-sec-num">02</div>
                    <div class="tb-sec-ttl">ENSURE ALL CONTRACTORS HAVE AND ARE WEARING THE CORRECT PPE</div>
                    <div class="tb-chevron" id="chev-2">&#8250;</div>
                </div>
                <div class="tb-sec-body" id="body-2">
                    <div class="tb-sec-inner">
                        <div class="tb-checklist tb-cl-2col">
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s2" id="ppe_hiviz" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">HI VIZ</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s2" id="ppe_boots" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">SAFETY BOOTS</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s2" id="ppe_hat" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">HARD HAT</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s2" id="ppe_glasses" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">SAFETY GLASSES</span>
                                </label>
                            </div>
                        </div>
                        <div class="tb-sec-err-msg" id="secErr-2"></div>
                    </div>
                </div>
            </div>

            <!-- ══ SECTION 3: HAZARDS AND CONTROLS ══════════════ -->
            <div class="tb-section" data-section="3">
                <div class="tb-sec-hdr" onclick="handleSecClick(3)">
                    <div class="tb-sec-num">03</div>
                    <div class="tb-sec-ttl">HAZARDS AND CONTROLS</div>
                    <div class="tb-chevron" id="chev-3">&#8250;</div>
                </div>
                <div class="tb-sec-body" id="body-3">
                    <div class="tb-sec-inner">
                        <div class="tb-checklist tb-cl-2col" id="hazardCheckList">
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s3" id="haz_traffic" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">TRAFFIC</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s3" id="haz_weather" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">WEATHER</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s3" id="haz_tm" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">TRAFFIC MANAGEMENT</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s3" id="haz_wetgear" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">WEAR CORRECT WET WEATHER GEAR</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s3" id="haz_fatigue" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">FATIGUE</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s3" id="haz_ground" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">GROUND CONDITIONS</span>
                                </label>
                            </div>
                            <div class="tb-ci tb-ci-full">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s3" id="haz_breaks" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">ENSURE BREAKS ARE TAKEN, WATER TO HYDRATE</span>
                                </label>
                            </div>
                            <div class="tb-ci tb-ci-full">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s3" id="haz_footing" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">BE AWARE OF YOUR FOOTING AND ALSO WHERE HEAVY MACHINERY IS PARKING</span>
                                </label>
                            </div>
                            <!-- OTHER HAZARD -->
                            <div class="tb-ci tb-ci-full" id="otherHazItem">

                                <div class="tb-ci-row">

                                    <label class="tb-ci-lbl">
                                        <input type="checkbox"
                                            name="s3"
                                            id="haz_other"
                                            class="tb-ci-inp" />

                                        <span class="tb-ci-box">
                                            <span class="tb-ci-dot"></span>
                                        </span>

                                        <span class="tb-ci-txt">OTHER HAZARD
                                        </span>
                                    </label>

                                    <button type="button"
                                        class="tb-expand-toggle"
                                        data-target="otherHazExpand"
                                        onclick="tbToggleOtherExpand(this)">
                                        &#9660;
                                    </button>

                                </div>

                                <div class="tb-expand" id="otherHazExpand">

                                    <div class="tb-expand-inner">

                                        <div class="tb-other-haz-row">

                                            <input type="text"
                                                id="otherHazInp"
                                                class="tb-input tb-expand-inp tb-disabled-input"
                                                placeholder="Enter new hazard..."
                                                disabled
                                                onkeydown="if(event.key==='Enter') tbAddHazard()" />

                                            <button type="button"
                                                class="tb-btn-add-haz"
                                                id="otherHazBtn"
                                                disabled
                                                onclick="tbAddHazard()">
                                                ADD
                                            </button>

                                        </div>

                                        <div class="tb-field-err"
                                            id="otherHazErr">
                                        </div>

                                    </div>

                                </div>
                                <div class="tb-sec-err-msg tb-expand-msg" id="otherHazExpandMsg"></div>
                            </div>
                        </div>
                        <div class="tb-sec-err-msg" id="secErr-3"></div>
                    </div>
                </div>
            </div>

            <!-- ══ SECTION 4: SAFETY ZONES ═══════════════════════ -->
            <div class="tb-section" data-section="4">
                <div class="tb-sec-hdr" onclick="handleSecClick(4)">
                    <div class="tb-sec-num">04</div>
                    <div class="tb-sec-ttl">SAFETY ZONES</div>
                    <div class="tb-chevron" id="chev-4">&#8250;</div>
                </div>
                <div class="tb-sec-body" id="body-4">
                    <div class="tb-sec-inner">
                        <div class="tb-checklist">
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s4" id="zone_nolane" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">NO GOING INTO A LIVE LANE</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s4" id="zone_tapers" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">EXPLAIN WHAT TAPERS/LONGITUDALS/LATERALS ARE GETTING PUT IN PLACE</span>
                                </label>
                            </div>
                        </div>
                        <div class="tb-sec-err-msg" id="secErr-4"></div>
                    </div>
                </div>
            </div>

            <!-- ══ SECTION 5: COMMUNICATION ══════════════════════ -->
            <div class="tb-section" data-section="5">
                <div class="tb-sec-hdr" onclick="handleSecClick(5)">
                    <div class="tb-sec-num">05</div>
                    <div class="tb-sec-ttl">COMMUNICATION</div>
                    <div class="tb-chevron" id="chev-5">&#8250;</div>
                </div>
                <div class="tb-sec-body" id="body-5">
                    <div class="tb-sec-inner">
                        <div class="tb-checklist">
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s5" id="comm_rts" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">RTs WILL BE GIVEN TO CONTRACTORS AND A RADIO CHECK DONE</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s5" id="comm_stms" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">CONTRACTORS MUST COMMUNICATE WITH STMS BEFORE MOVING CONES</span>
                                </label>
                            </div>
                        </div>
                        <div class="tb-sec-err-msg" id="secErr-5"></div>
                    </div>
                </div>
            </div>

            <!-- ══ SECTION 6: CONTINGENCY PLAN ═══════════════════ -->
            <div class="tb-section" data-section="6">
                <div class="tb-sec-hdr" onclick="handleSecClick(6)">
                    <div class="tb-sec-num">06</div>
                    <div class="tb-sec-ttl">CONTINGENCY PLAN</div>
                    <div class="tb-chevron" id="chev-6">&#8250;</div>
                </div>
                <div class="tb-sec-body" id="body-6">
                    <div class="tb-sec-inner">
                        <div class="tb-checklist">
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s6" id="cont_emergency" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">ANY EMERGENCY SERVICES OR WIDE LOADS WILL HAVE A STOP/STOP IN PLACE</span>
                                </label>
                            </div>
                        </div>
                        <div class="tb-sec-err-msg" id="secErr-6"></div>
                    </div>
                </div>
            </div>

            <!-- ══ SECTION 7: SIGNING OF HAZARD SHEET ════════════ -->
            <div class="tb-section" data-section="7">
                <div class="tb-sec-hdr" onclick="handleSecClick(7)">
                    <div class="tb-sec-num">07</div>
                    <div class="tb-sec-ttl">SIGNING OF HAZARD SHEET</div>
                    <div class="tb-chevron" id="chev-7">&#8250;</div>
                </div>
                <div class="tb-sec-body" id="body-7">
                    <div class="tb-sec-inner">
                        <div class="tb-checklist">
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s7" id="sign_tmp" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">TMP FURTHER IS AVAILABLE FOR ANYTHING FURTHER</span>
                                </label>
                            </div>
                            <div class="tb-ci">
                                <label class="tb-ci-lbl">
                                    <input type="checkbox" name="s7" id="sign_happy" class="tb-ci-inp" />
                                    <span class="tb-ci-box"><span class="tb-ci-dot"></span></span>
                                    <span class="tb-ci-txt">IF HAPPY WITH THE TOOLBOX AND QUESTIONS HAVE BEEN ANSWERED HAVE EVERYONE SIGN</span>
                                </label>
                            </div>
                        </div>
                        <div class="tb-sec-err-msg" id="secErr-7"></div>
                    </div>
                </div>
            </div>

            <!-- DESKTOP NAVIGATION ───────────────────────────── -->
            <div class="tb-nav-desktop">
                <button type="button" class="tb-btn tb-btn-next" onclick="doSubmit()">CONTINUE</button>
            </div>

        </main>

        <!-- MOBILE STICKY NAVIGATION ─────────────────────── -->
        <nav class="tb-nav-mobile" id="mobileNav">
            <button type="button" id="btnNextPage" class="tb-mnav-btn tb-mnav-next" onclick="doSubmit()">CONTINUE</button>
        </nav>

    </form>

    <script>
        (function () {
            'use strict';

            var SECTION_MIN = 1;
            var SECTION_MAX = 7;
            var cur = SECTION_MIN;

            /* ── EXPAND MAP: personal safety items with text inputs */
            var EXPAND_MAP = {
                safe_evac: { expand: 'evacExpand', input: 'evacLocation', err: 'evacErr', msg: 'Please enter evacuation point.' },
                safe_firstaid: { expand: 'firstaidExpand', input: 'firstaidLocation', err: 'firstaidErr', msg: 'Please enter first aid kit & fire extinguisher location.' },
                safe_medical: { expand: 'medicalExpand', input: 'medicalLocation', err: 'medicalErr', msg: 'Please enter medical centre or hospital location.' },
                safe_aider: { expand: 'aiderExpand', input: 'aiderName', err: 'aiderErr', msg: "Please enter the first aider's name." }
            };

            /* ── INIT ─────────────────────────────────────────── */
            function init() {
                var now = new Date();
                var pad = function (n) { return String(n).padStart(2, '0'); };
                document.getElementById('txtDate').value =
                    pad(now.getDate()) + '/' + pad(now.getMonth() + 1) + '/' + now.getFullYear();

                document.getElementById('txtName').value = 'Essvaran';
                sessionStorage.setItem('tb_name', 'Essvaran');
                restorePersonalSafety();
                restoreHazards();
                activateSection(SECTION_MIN, false);

                [
                    {
                        checkbox: 'safe_evac',
                        expand: 'evacExpand',
                        input: 'evacLocation'
                    },
                    {
                        checkbox: 'safe_firstaid',
                        expand: 'firstaidExpand',
                        input: 'firstaidLocation'
                    },
                    {
                        checkbox: 'safe_medical',
                        expand: 'medicalExpand',
                        input: 'medicalLocation'
                    },
                    {
                        checkbox: 'safe_aider',
                        expand: 'aiderExpand',
                        input: 'aiderName'
                    }
                ].forEach(function (item) {

                    var checkbox =
                        document.getElementById(item.checkbox);

                    checkbox.addEventListener('change', function () {

                        var panel =
                            document.getElementById(item.expand);

                        var btn =
                            document.querySelector(
                                '[data-target="' + item.expand + '"]'
                            );

                        var input =
                            document.getElementById(item.input);

                        if (!panel || !btn || !input) {
                            return;
                        }

                        /* CHECKED */
                        if (this.checked) {

                            panel.classList.add('open');

                            btn.innerHTML = '&#9650;';

                            input.disabled = false;

                            input.classList.remove(
                                'tb-disabled-input'
                            );

                        }

                        /* UNCHECKED */
                        else {

                            panel.classList.remove('open');

                            btn.innerHTML = '&#9660;';

                            input.disabled = true;

                            input.value = '';

                            input.classList.add(
                                'tb-disabled-input'
                            );
                        }
                    });
                    var otherHazCheckbox =
                        document.getElementById('haz_other');

                    if (otherHazCheckbox) {

                        otherHazCheckbox.addEventListener(
                            'change',
                            function () {

                                var panel =
                                    document.getElementById(
                                        'otherHazExpand'
                                    );

                                var btn =
                                    document.querySelector(
                                        '[data-target="otherHazExpand"]'
                                    );

                                var input =
                                    document.getElementById(
                                        'otherHazInp'
                                    );

                                var addBtn =
                                    document.getElementById(
                                        'otherHazBtn'
                                    );

                                if (!panel || !btn || !input || !addBtn) {
                                    return;
                                }

                                /* CHECKED */
                                if (this.checked) {

                                    panel.classList.add('open');

                                    btn.innerHTML = '&#9650;';

                                    input.disabled = false;

                                    addBtn.disabled = false;

                                    input.classList.remove(
                                        'tb-disabled-input'
                                    );
                                }

                                /* UNCHECKED */
                                else {

                                    panel.classList.remove('open');

                                    btn.innerHTML = '&#9660;';

                                    input.disabled = true;

                                    addBtn.disabled = true;

                                    input.value = '';

                                    input.classList.add(
                                        'tb-disabled-input'
                                    );
                                }
                            }
                        );
                    }
                });
            }

            /* ── RESTORE PERSONAL SAFETY ──────────────────────── */
            function restorePersonalSafety() {
                try {
                    var saved = JSON.parse(sessionStorage.getItem('tb_safety') || '[]');
                    saved.forEach(function (item) {
                        var cb = document.getElementById(item.id);
                        if (!cb) return;
                        cb.checked = true;
                        var lbl = cb.closest('.tb-ci-lbl');
                        if (lbl) lbl.classList.add('is-checked');
                        if (item.expandId && item.expanded) {
                            var panel = document.getElementById(item.expandId);
                            if (panel) panel.classList.add('open');
                            var btn = document.querySelector('[data-target="' + item.expandId + '"]');
                            if (btn) btn.innerHTML = '&#9650;';
                        }
                        if (item.inputId && item.value) {
                            var inp = document.getElementById(item.inputId);
                            if (inp) inp.value = item.value;
                        }
                    });
                } catch (e) { }
            }

            /* ── RESTORE HAZARDS ──────────────────────────────── */
            function restoreHazards() {
                try {
                    var saved = JSON.parse(sessionStorage.getItem('tb_hazards') || '{}');
                    if (saved.custom) {
                        saved.custom.forEach(function (label) { addHazardCheckbox(label, false); });
                    }
                    if (saved.selected) {
                        saved.selected.forEach(function (id) {
                            var cb = document.getElementById(id);
                            if (cb) { cb.checked = true; var lbl = cb.closest('.tb-ci-lbl'); if (lbl) lbl.classList.add('is-checked'); }
                        });
                    }
                } catch (e) { }
            }

            /* ── SECTION MANAGEMENT ───────────────────────────── */
            function activateSection(n, doScroll) {
                cur = n;
                document.querySelectorAll('.tb-section').forEach(function (sec) {
                    var sn = parseInt(sec.dataset.section, 10);
                    var body = document.getElementById('body-' + sn);
                    var chev = document.getElementById('chev-' + sn);
                    if (sn === n) {
                        sec.classList.add('active');
                        if (body) body.classList.add('open');
                        if (chev) chev.classList.add('rot');
                    } else {
                        sec.classList.remove('active');
                        if (body) body.classList.remove('open');
                        if (chev) chev.classList.remove('rot');
                    }
                });
                if (doScroll) {
                    var target = document.querySelector('.tb-section[data-section="' + n + '"]');
                    if (target) setTimeout(function () { target.scrollIntoView({ behavior: 'smooth', block: 'start' }); }, 50);
                }
            }

            window.handleSecClick = function (n) {
                if (window.innerWidth >= 768) return;
                if (cur === n) {
                    var body = document.getElementById('body-' + n);
                    var chev = document.getElementById('chev-' + n);
                    var sec = document.querySelector('.tb-section[data-section="' + n + '"]');
                    if (body) body.classList.remove('open');
                    if (chev) chev.classList.remove('rot');
                    if (sec) sec.classList.remove('active');
                    cur = 0;
                } else {
                    activateSection(n, false);
                }
            };

            /* ── EXPAND TOGGLE (personal safety items) ────────── */
            window.tbToggleExpand = function (expandId, btn) {

                var map = {
                    evacExpand: {
                        checkbox: 'safe_evac',
                        input: 'evacLocation'
                    },
                    firstaidExpand: {
                        checkbox: 'safe_firstaid',
                        input: 'firstaidLocation'
                    },
                    medicalExpand: {
                        checkbox: 'safe_medical',
                        input: 'medicalLocation'
                    },
                    aiderExpand: {
                        checkbox: 'safe_aider',
                        input: 'aiderName'
                    }
                };

                var item = map[expandId];

                if (!item) return;

                var checkbox =
                    document.getElementById(item.checkbox);

                var msgEl =
                    document.getElementById(
                        expandId + 'Msg'
                    );

                if (!checkbox.checked) {

                    if (msgEl) {

                        msgEl.textContent =
                            'Please select the checkbox first.';

                        setTimeout(function () {
                            msgEl.textContent = '';
                        }, 2500);
                    }

                    return;
                }

                var panel =
                    document.getElementById(expandId);

                var input =
                    document.getElementById(item.input);

                if (!panel || !input) return;

                var isOpen =
                    panel.classList.toggle('open');

                btn.innerHTML =
                    isOpen ? '&#9650;' : '&#9660;';

                if (isOpen) {

                    input.disabled = false;

                    input.classList.remove(
                        'tb-disabled-input'
                    );

                } else {

                    input.disabled = true;

                    input.classList.add(
                        'tb-disabled-input'
                    );
                }
            };
            window.tbToggleOtherExpand = function (btn) {

                var checkbox =
                    document.getElementById('haz_other');

                var msgEl =
                    document.getElementById(
                        'otherHazExpandMsg'
                    );

                if (!checkbox.checked) {

                    if (msgEl) {

                        msgEl.textContent =
                            'Please select the checkbox first.';

                        setTimeout(function () {
                            msgEl.textContent = '';
                        }, 2500);
                    }

                    return;
                }
                var panel =
                    document.getElementById('otherHazExpand');

                var input =
                    document.getElementById('otherHazInp');

                var addBtn =
                    document.getElementById('otherHazBtn');

                if (!panel || !input || !addBtn) {
                    return;
                }

                var isOpen =
                    panel.classList.toggle('open');

                btn.innerHTML =
                    isOpen ? '&#9650;' : '&#9660;';

                if (isOpen) {

                    input.disabled = false;

                    addBtn.disabled = false;

                    input.classList.remove(
                        'tb-disabled-input'
                    );

                } else {

                    input.disabled = true;

                    addBtn.disabled = true;

                    input.classList.add(
                        'tb-disabled-input'
                    );
                }
            };
            /* ── ADD HAZARD DYNAMICALLY ───────────────────────── */
            window.tbAddHazard = function () {
                var inpEl = document.getElementById('otherHazInp');
                var errEl = document.getElementById('otherHazErr');
                var label = inpEl.value.trim();
                errEl.textContent = '';
                errEl.classList.remove('show');
                if (!label) {
                    errEl.textContent = 'Please enter a hazard name.';
                    errEl.classList.add('show');
                    return;
                }
                var dup = false;
                document.querySelectorAll('#hazardCheckList .tb-ci-txt').forEach(function (el) {
                    if (el.textContent.trim().toUpperCase() === label.toUpperCase()) dup = true;
                });
                if (dup) {
                    errEl.textContent = '"' + label + '" already exists.';
                    errEl.classList.add('show');
                    return;
                }
                addHazardCheckbox(label, true);
                inpEl.value = '';
                saveHazards();
            };

            function addHazardCheckbox(label, checked) {
                var list = document.getElementById('hazardCheckList');
                var anchor = document.getElementById('otherHazItem');
                var uid = 'haz_custom_' + Date.now();
                var div = document.createElement('div');
                div.className = 'tb-ci tb-ci-full';
                div.innerHTML =
                    '<label class="tb-ci-lbl' + (checked ? ' is-checked' : '') + '">' +
                    '<input type="checkbox" name="s3" id="' + uid + '" class="tb-ci-inp"' + (checked ? ' checked' : '') + ' />' +
                    '<span class="tb-ci-box"><span class="tb-ci-dot"></span></span>' +
                    '<span class="tb-ci-txt">' + label.toUpperCase() + '</span>' +
                    '</label>';
                list.insertBefore(div, anchor);
                if (checked) {
                    var sec = document.querySelector('.tb-section[data-section="3"]');
                    if (sec) { sec.classList.remove('tb-sec-has-err'); clearSecErr(3); }
                }
            }

            /* ── SESSION STORAGE — HAZARDS ────────────────────── */
            function saveHazards() {

                var selected = [];
                var custom = [];

                document
                    .querySelectorAll('#hazardCheckList input[type="checkbox"]')
                    .forEach(function (cb) {

                        if (cb.id === 'haz_other') return;

                        var isCustom =
                            cb.id.indexOf('haz_custom_') === 0;

                        var txt =
                            cb.closest('.tb-ci-lbl')
                                ? cb.closest('.tb-ci-lbl')
                                    .querySelector('.tb-ci-txt')
                                : null;

                        var label =
                            txt ? txt.textContent.trim() : '';

                        // store all custom hazards
                        if (isCustom && label) {
                            custom.push(label);
                        }

                        // predefined selected hazards
                        if (!isCustom && cb.checked) {
                            selected.push(cb.id);
                        }

                        // selected custom hazards
                        if (isCustom && cb.checked && label) {
                            selected.push(label);
                        }
                    });

                sessionStorage.setItem(
                    'tb_hazards',
                    JSON.stringify({
                        selected: selected,
                        custom: custom
                    })
                );
            }

            /* ── SESSION STORAGE — PERSONAL SAFETY ───────────── */
            function savePersonalSafety() {
                var items = [];
                Object.keys(EXPAND_MAP).forEach(function (id) {
                    var cb = document.getElementById(id);
                    var map = EXPAND_MAP[id];
                    var panel = document.getElementById(map.expand);
                    var inp = document.getElementById(map.input);
                    items.push({
                        id: id,
                        expandId: map.expand,
                        inputId: map.input,
                        checked: cb ? cb.checked : false,
                        expanded: panel ? panel.classList.contains('open') : false,
                        value: inp ? inp.value.trim() : ''
                    });
                });
                var rts = document.getElementById('safe_rts');
                if (rts) items.push({ id: 'safe_rts', checked: rts.checked });
                sessionStorage.setItem('tb_safety', JSON.stringify(items.filter(function (i) { return i.checked; })));
                var evacInp = document.getElementById('evacLocation');
                if (evacInp) sessionStorage.setItem('tb_evac_loc', evacInp.value.trim());
            }

            /* ── CHANGE HANDLER ───────────────────────────────── */
            document.addEventListener('change', function (e) {
                if (!e.target.classList.contains('tb-ci-inp')) return;
                if (e.target.id === 'haz_other') return;

                var lbl = e.target.closest('.tb-ci-lbl');
                if (lbl) lbl.classList.toggle('is-checked', e.target.checked);

                if (e.target.checked) {
                    var errSec = e.target.closest('.tb-section');
                    if (errSec) {
                        var sn = parseInt(errSec.dataset.section, 10);
                        errSec.classList.remove('tb-sec-has-err');
                        clearSecErr(sn);
                    }
                    if (e.target.classList.contains('tb-ci-chk')) {

                        var introChecks =
                            document.querySelector('.tb-intro-checks');

                        var introErr =
                            document.getElementById('introErr');

                        var bothChecked =
                            document.getElementById('chkIntroduce').checked &&
                            document.getElementById('chkTMP').checked;

                        if (bothChecked) {

                            if (introChecks) {
                                introChecks.classList.remove('tb-has-err');
                            }

                            if (introErr) {
                                introErr.textContent = '';
                            }
                        }
                    }
                }

                if (e.target.name === 's1') savePersonalSafety();
                if (e.target.name === 's3') saveHazards();
            });

            /* ── INPUT HANDLER ────────────────────────────────── */
            document.addEventListener('input', function (e) {
                if (e.target.classList.contains('tb-expand-inp')) {
                    if (e.target.value.trim()) {
                        var idMap = { evacLocation: 'evacErr', firstaidLocation: 'firstaidErr', medicalLocation: 'medicalErr', aiderName: 'aiderErr' };
                        var errId = idMap[e.target.id];
                        if (errId) document.getElementById(errId).classList.remove('show');
                    }
                    savePersonalSafety();
                }
                if (e.target.id === 'evacLocation') sessionStorage.setItem('tb_evac_loc', e.target.value.trim());
            });

            /* ── SEC ERROR HELPERS ────────────────────────────── */
            function setSecErr(n, msg) {
                var el = document.getElementById('secErr-' + n);
                if (el) el.textContent = msg;
            }
            function clearSecErr(n) {
                var el = document.getElementById('secErr-' + n);
                if (el) el.textContent = '';
            }

            /* ── SUBMIT ───────────────────────────────────────── */
            window.doSubmit = function () {
                var valid = true;
                var firstErr = null;
                var isMobile = window.innerWidth < 768;

                /* intro checkboxes */
                var chkIntroduce = document.getElementById('chkIntroduce');
                var chkTMP = document.getElementById('chkTMP');

                /* per-section: at least one checkbox required */
                var sectionMessages = {
                    1: 'Please select at least one personal safety item.',
                    2: 'Please select at least one PPE item.',
                    3: 'Please select at least one hazard item.',
                    4: 'Please select at least one safety zone item.',
                    5: 'Please select at least one communication item.',
                    6: 'Please select the contingency plan checkbox.',
                    7: 'Please select at least one signing checkbox.'
                };
                for (var i = 1; i <= SECTION_MAX; i++) {
                    var hasSel;

                    if (i === 3) {

                        hasSel = !!document.querySelector(
                            '#hazardCheckList input[name="s3"]:checked:not(#haz_other)'
                        );

                    } else {

                        hasSel = !!document.querySelector(
                            'input[name="s' + i + '"]:checked'
                        );
                    }
                    var sec = document.querySelector('.tb-section[data-section="' + i + '"]');
                    if (!hasSel) {
                        valid = false;
                        if (sec) sec.classList.add('tb-sec-has-err');
                        setSecErr(i, sectionMessages[i]);
                        if (!firstErr) firstErr = sec;
                        if (isMobile && sec) {
                            sec.classList.add('active');
                            var body = document.getElementById('body-' + i);
                            var chev = document.getElementById('chev-' + i);
                            if (body) body.classList.add('open');
                            if (chev) chev.classList.add('rot');
                        }
                    } else {
                        if (sec) sec.classList.remove('tb-sec-has-err');
                        clearSecErr(i);
                    }
                }
                var introChecks = document.querySelector('.tb-intro-checks');

                if (!chkIntroduce.checked || !chkTMP.checked) {

                    valid = false;

                    if (introChecks) {
                        introChecks.classList.add('tb-has-err');
                    }

                    var introErr =
                        document.getElementById('introErr');

                    if (introErr) {
                        introErr.textContent =
                            'Please select both checkboxes.';
                    }

                    if (!firstErr) {
                        firstErr = introChecks;
                    }

                } else {

                    if (introChecks) {
                        introChecks.classList.remove('tb-has-err');
                    }

                    var introErr =
                        document.getElementById('introErr');

                    if (introErr) {
                        introErr.textContent = '';
                    }
                }

                /* expandable input validation (section 1) */
                Object.keys(EXPAND_MAP).forEach(function (id) {
                    var cb = document.getElementById(id);
                    var map = EXPAND_MAP[id];
                    var inp = document.getElementById(map.input);
                    var errEl = document.getElementById(map.err);
                    if (cb && cb.checked && inp && !inp.value.trim()) {
                        valid = false;
                        if (errEl) errEl.classList.add('show');
                        var panel = document.getElementById(map.expand);
                        if (panel && !panel.classList.contains('open')) {

                            panel.classList.add('open');

                            var btn = document.querySelector(
                                '[data-target="' + map.expand + '"]'
                            );

                            if (btn) {
                                btn.innerHTML = '&#9650;';
                            }

                            /* IMPORTANT FIX */
                            inp.disabled = false;

                            inp.classList.remove(
                                'tb-disabled-input'
                            );
                        }
                        if (!firstErr) firstErr = inp;
                    } else if (errEl) {
                        errEl.classList.remove('show');
                    }
                });

                if (!valid) {
                    if (firstErr) firstErr.scrollIntoView({ behavior: 'smooth', block: 'start' });
                    return false;
                }

                sessionStorage.setItem('tb_name', 'Essvaran');
                window.location.href = 'DisplayForm.aspx';
                return false;
            };

            document.addEventListener('DOMContentLoaded', init);
            function toggleExpandableInput(checkboxId, inputId) {

                var checkbox = document.getElementById(checkboxId);
                var input = document.getElementById(inputId);

                if (!checkbox || !input) return;

                if (checkbox.checked) {
                    input.disabled = false;
                    input.classList.remove('tb-disabled-input');
                } else {
                    input.disabled = true;
                    input.value = '';
                    input.classList.add('tb-disabled-input');
                }
            }
        }());
    </script>
</body>
</html>
