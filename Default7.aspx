<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default7.aspx.cs" Inherits="Default7" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>MRM PAINT APP - Draw Design</title>
    <link href="https://fonts.googleapis.com/css?family=Muli:300,400,500,600,700,800,900&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="css/bootstrap.min.css" type="text/css" />
    <link rel="stylesheet" href="css/font-awesome.min.css" type="text/css" />
    <link rel="stylesheet" href="css/style.css" type="text/css" />
    <style type="text/css">
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { background: #f0f0f0; font-family: 'Muli', sans-serif; overflow: hidden; }

        /* Isolate draw page controls from global site overrides */
        .draw-layout button,
        .draw-layout input[type="button"],
        .draw-layout input[type="submit"],
        .draw-layout select,
        .draw-layout textarea {
            box-shadow: none !important;
            transform: none !important;
            letter-spacing: normal !important;
        }

        .draw-layout button:hover,
        .draw-layout input[type="button"]:hover,
        .draw-layout input[type="submit"]:hover {
            transform: none !important;
            filter: none !important;
        }

        .draw-header {
            background: linear-gradient(135deg, #f7fbff 0%, #edf4fb 100%);
            border-bottom: 1px solid #d6e1ed;
            padding: 10px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            height: 48px;
        }
        .draw-header-title { font-size: 17px; font-weight: 800; color: #2f4f6f; }
        .draw-back-link {
            font-size: 12px; font-weight: 700; color: #222;
            text-decoration: none; border: 1px solid #ccc;
            padding: 5px 14px; border-radius: 6px; transition: background 0.2s;
        }
        .draw-back-link:hover { background: #f0f0f0; text-decoration: none; }

        .zoom-bar {
            background: #f8fbff; border-bottom: 1px solid #d6e1ed;
            padding: 5px 16px; height: 36px;
            display: flex; align-items: center; gap: 8px;
        }
        .zoom-bar button {
            width: 26px; height: 26px; border: 1px solid #ddd;
            border-radius: 5px; background: #f8f8f8; cursor: pointer;
            font-size: 15px; font-weight: 700; color: #333;
            display: flex; align-items: center; justify-content: center;
            padding: 0 !important;
        }
        .zoom-bar button:hover { background: #eee; }
        .zoom-label { font-size: 12px; font-weight: 700; color: #333; min-width: 40px; text-align: center; }
        .coord-info { font-size: 11px; color: #999; margin-left: 12px; }

        .draw-layout { display: flex; height: calc(100vh - 84px); }

        .draw-toolbar {
            width: 56px; background: #fff;
            border-right: 1px solid #e0e0e0;
            display: flex; flex-direction: column;
            align-items: center; padding: 10px 0; gap: 2px;
            overflow-y: auto; flex-shrink: 0;
        }
        .tool-btn {
            width: 40px; height: 40px;
            background: transparent !important; border: 1px solid transparent !important;
            border-radius: 7px; cursor: pointer;
            display: flex; align-items: center; justify-content: center;
            position: relative; transition: background 0.15s, border-color 0.15s;
            padding: 0 !important;
            min-height: 40px;
        }
        .tool-btn:hover { background: #f5f5f5; border-color: #ddd; }
        .tool-btn.active { background: #2f4f6f !important; border-color: #2f4f6f !important; }
        .tool-btn svg { width: 18px; height: 18px; display: block; }
        .tool-btn.active svg { stroke: #ffffff !important; }
        .tool-sep { width: 28px; height: 1px; background: #eee; margin: 4px 0; }
        .tool-btn::after {
            content: attr(data-tip);
            position: absolute; left: 50px; top: 50%;
            transform: translateY(-50%);
            background: #1a1a1a; color: #fff;
            font-size: 11px; font-family: 'Muli', sans-serif;
            white-space: nowrap; padding: 4px 8px;
            border-radius: 4px; opacity: 0; pointer-events: none;
            transition: opacity 0.15s; z-index: 999;
        }
        .tool-btn:hover::after { opacity: 1; }

        .canvas-area {
            flex: 1; background: #d0d0d0;
            overflow: auto; display: flex;
            align-items: flex-start; justify-content: center;
            padding: 20px;
        }
        .canvas-wrap {
            display: inline-block;
            box-shadow: 0 4px 28px rgba(0,0,0,0.22);
            border-radius: 3px; overflow: hidden;
            transform-origin: top left;
        }
        #mainCanvas { display: block; background: #fff; cursor: crosshair; }

        .draw-panel {
            width: 210px; background: #fff;
            border-left: 1px solid #e0e0e0;
            overflow-y: auto; flex-shrink: 0;
            padding: 14px 12px;
            display: flex; flex-direction: column; gap: 16px;
        }
        .ps-title {
            font-size: 10px; font-weight: 700; color: #aaa;
            text-transform: uppercase; letter-spacing: 1px; margin-bottom: 7px;
        }
        .p-row { display: flex; align-items: center; gap: 8px; margin-bottom: 7px; }
        .p-row label {
            font-size: 11px; color: #555; font-weight: 600;
            min-width: 52px; font-family: 'Muli', sans-serif;
        }
        .p-row input[type="range"] { flex: 1; accent-color: #1a1a1a; }
        .p-row span { font-size: 11px; font-weight: 700; color: #222; min-width: 26px; text-align: right; }
        .color-main {
            width: 100%; height: 40px; border: 1px solid #ddd;
            border-radius: 7px; cursor: pointer; margin-bottom: 9px;
        }
        .palette-grid {
            display: grid;
            grid-template-columns: repeat(8,1fr);
            gap: 4px;
            margin-bottom: 8px;
            max-height: 150px;
            overflow-y: auto;
            padding-right: 2px;
        }
        .pswatch {
            width: 100%; aspect-ratio: 1; border-radius: 4px;
            border: 1.5px solid transparent; cursor: pointer;
            transition: transform 0.1s, border-color 0.1s;
        }
        .pswatch:hover { transform: scale(1.18); border-color: #aaa; }
        .hex-input-row { display: flex; gap: 6px; margin-bottom: 8px; }
        .hex-input {
            flex: 1;
            border: 1px solid #d1d7de;
            border-radius: 6px;
            padding: 6px 8px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            font-family: 'Muli', sans-serif;
            color: #2b3e52;
            background: #fff;
        }
        .btn-mini {
            border: 1px solid #c8d2dc;
            background: #eef4fb;
            color: #2f4f6f;
            border-radius: 6px;
            padding: 0 10px;
            font-size: 11px;
            font-weight: 700;
            cursor: pointer;
            min-height: 30px;
        }
        .btn-mini:hover { background: #e2edf8; }
        .recent-row { display: flex; gap: 4px; flex-wrap: wrap; }
        .rcol {
            width: 20px; height: 20px; border-radius: 50%;
            border: 1.5px solid #ddd; cursor: pointer; transition: transform 0.1s;
        }
        .rcol:hover { transform: scale(1.2); }
        .upload-lbl {
            display: block; background: #f5f5f5;
            border: 1px dashed #ccc; border-radius: 7px;
            padding: 9px; text-align: center; cursor: pointer;
            font-size: 11px; color: #555; font-family: 'Muli', sans-serif;
            font-weight: 600; transition: background 0.2s;
        }
        .upload-lbl:hover { background: #eaeaea; }
        #imgUpload { display: none; }
        .canvas-meta { font-size: 10px; color: #bbb; text-align: center; margin-top: 4px; }
        .p-select {
            flex: 1; border: 1px solid #ddd; border-radius: 5px;
            padding: 4px 8px; font-size: 11px;
            font-family: 'Muli', sans-serif; outline: none;
            background: #fff; color: #333;
        }
        .btn-act {
            width: 100%; padding: 8px; border-radius: 6px;
            font-size: 11px; font-weight: 700; cursor: pointer;
            font-family: 'Muli', sans-serif; text-transform: uppercase;
            letter-spacing: 0.5px; border: none; margin-bottom: 5px;
            transition: background 0.2s; display: block;
            box-shadow: none !important;
            transform: none !important;
        }
        .btn-save-srv { background: #cc0000; color: #fff; }
        .btn-save-srv:hover { background: #aa0000; }
        .btn-dl { background: #1a4fa0; color: #fff; }
        .btn-dl:hover { background: #133a7a; }
        .btn-clr { background: #f0f0f0; color: #555; border: 1px solid #ddd; }
        .btn-clr:hover { background: #e0e0e0; }
        .saved-banner {
            background: #e8f5e9; border: 1px solid #a5d6a7;
            color: #2e7d32; font-size: 11px; font-weight: 700;
            padding: 8px 10px; border-radius: 6px;
            text-align: center; display: none;
        }
    </style>
</head>
<body>
<form id="form1" runat="server">

    <div class="draw-header">
        <div class="draw-header-title">MRM PAINT APP - Design Tool</div>
        <a href="Newrequest.aspx" class="draw-back-link">Back</a>
    </div>

    <div class="zoom-bar">
        <button type="button" onclick="zoomOut()">-</button>
        <span class="zoom-label" id="zoomLabel">100%</span>
        <button type="button" onclick="zoomIn()">+</button>
        <button type="button" onclick="zoomReset()" style="width:auto;padding:0 10px;font-size:11px;">Reset</button>
        <span class="coord-info" id="coordLabel">x: 0, y: 0</span>
        <span style="margin-left:auto;font-size:11px;color:#999;" id="szLabel">800 x 600</span>
    </div>

    <div class="draw-layout">

        <!-- LEFT TOOLBAR -->
        <div class="draw-toolbar">

            <button type="button" class="tool-btn active" id="btn-brush" data-tip="Brush (B)" onclick="setTool('brush')">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 19l7-7 3 3-7 7-3-3z"/>
                    <path d="M18 13l-1.5-7.5L2 2l3.5 14.5L13 18l5-5z"/>
                    <circle cx="11" cy="11" r="2"/>
                </svg>
            </button>

            <button type="button" class="tool-btn" id="btn-eraser" data-tip="Eraser (E)" onclick="setTool('eraser')">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M20 20H7L3 16l10-10 7 7-3.5 3.5"/>
                    <path d="M6 15l3 3"/>
                </svg>
            </button>

            <button type="button" class="tool-btn" id="btn-fill" data-tip="Fill Bucket (F)" onclick="setTool('fill')">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M2 20h20"/>
                    <path d="M5 20V8l7-6 7 6v12"/>
                    <path d="M9 20v-6h6v6"/>
                </svg>
            </button>

            <div class="tool-sep"></div>

            <button type="button" class="tool-btn" id="btn-line" data-tip="Line (L)" onclick="setTool('line')">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round">
                    <line x1="4" y1="20" x2="20" y2="4"/>
                </svg>
            </button>

            <button type="button" class="tool-btn" id="btn-rect" data-tip="Rectangle (R)" onclick="setTool('rect')">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="3" width="18" height="18" rx="2"/>
                </svg>
            </button>

            <button type="button" class="tool-btn" id="btn-circle" data-tip="Circle (C)" onclick="setTool('circle')">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2">
                    <circle cx="12" cy="12" r="9"/>
                </svg>
            </button>

            <button type="button" class="tool-btn" id="btn-arrow" data-tip="Arrow (A)" onclick="setTool('arrow')">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="5" y1="19" x2="19" y2="5"/>
                    <polyline points="13 5 19 5 19 11"/>
                </svg>
            </button>

            <button type="button" class="tool-btn" id="btn-text" data-tip="Add Text (T)" onclick="setTool('text')">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="4 7 4 4 20 4 20 7"/>
                    <line x1="9" y1="20" x2="15" y2="20"/>
                    <line x1="12" y1="4" x2="12" y2="20"/>
                </svg>
            </button>

            <div class="tool-sep"></div>

            <button type="button" class="tool-btn" id="btn-undo" data-tip="Undo (Ctrl+Z)" onclick="undo()">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="9 14 4 9 9 4"/>
                    <path d="M20 20v-7a4 4 0 0 0-4-4H4"/>
                </svg>
            </button>

            <button type="button" class="tool-btn" id="btn-redo" data-tip="Redo (Ctrl+Y)" onclick="redo()">
                <svg viewBox="0 0 24 24" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="15 14 20 9 15 4"/>
                    <path d="M4 20v-7a4 4 0 0 1 4-4h12"/>
                </svg>
            </button>

        </div>

        <!-- CANVAS -->
        <div class="canvas-area" id="canvasArea">
            <div class="canvas-wrap" id="canvasWrap">
                <canvas id="mainCanvas" width="800" height="600"></canvas>
            </div>
        </div>

        <!-- RIGHT PANEL -->
        <div class="draw-panel">

            <div>
                <div class="ps-title">Image</div>
                <label class="upload-lbl" for="imgUpload">Click to upload building photo</label>
                <input type="file" id="imgUpload" accept="image/*" />
                <div class="canvas-meta" id="canvasMeta">No image loaded - 800 x 600</div>
            </div>

            <div>
                <div class="ps-title">Color</div>
                <input type="color" id="brushColor" value="#e74c3c" class="color-main" />
                <div class="hex-input-row">
                    <input type="text" id="hexInput" class="hex-input" value="#E74C3C" maxlength="7" />
                    <button type="button" class="btn-mini" onclick="applyHexColor()">Apply</button>
                </div>
                <div class="palette-grid" id="paletteGrid"></div>
                <div class="ps-title" style="margin-top:4px;">Recent</div>
                <div class="recent-row" id="recentRow"></div>
            </div>

            <div>
                <div class="ps-title">Brush</div>
                <div class="p-row">
                    <label>Size</label>
                    <input type="range" id="brushSize" min="1" max="80" value="10" step="1"
                        oninput="document.getElementById('bsv').innerText=this.value" />
                    <span id="bsv">10</span>
                </div>
                <div class="p-row">
                    <label>Opacity</label>
                    <input type="range" id="brushOpacity" min="5" max="100" value="100" step="1"
                        oninput="document.getElementById('bov').innerText=this.value+'%'" />
                    <span id="bov">100%</span>
                </div>
                <div class="p-row">
                    <label>Softness</label>
                    <input type="range" id="brushSoft" min="0" max="30" value="0" step="1"
                        oninput="document.getElementById('bfv').innerText=this.value" />
                    <span id="bfv">0</span>
                </div>
                <div class="p-row">
                    <label>Style</label>
                    <select id="brushStyle" class="p-select">
                        <option value="round">Round</option>
                        <option value="square">Square</option>
                        <option value="spray">Spray</option>
                    </select>
                </div>
            </div>

            <div>
                <div class="ps-title">Shape Options</div>
                <div class="p-row">
                    <label>Fill</label>
                    <input type="checkbox" id="shapeFill" style="width:15px;height:15px;cursor:pointer;" />
                    <input type="color" id="fillColor" value="#fde8e8"
                        style="width:36px;height:26px;border:1px solid #ddd;border-radius:4px;cursor:pointer;padding:2px;" />
                </div>
                <div class="p-row">
                    <label>Stroke</label>
                    <select id="strokeStyle" class="p-select">
                        <option value="solid">Solid</option>
                        <option value="dashed">Dashed</option>
                        <option value="dotted">Dotted</option>
                    </select>
                </div>
                <div class="p-row">
                    <label>Font px</label>
                    <input type="range" id="fontSize" min="10" max="72" value="22" step="1"
                        oninput="document.getElementById('fsv').innerText=this.value" />
                    <span id="fsv">22</span>
                </div>
            </div>

            <div>
                <div class="ps-title">Actions</div>
                <div class="saved-banner" id="savedBanner">Image saved successfully!</div>
                <asp:HiddenField ID="hfImageData" runat="server" />
                <asp:Button ID="btnSave" runat="server"
                    Text="Save and Send to Admin"
                    CssClass="btn-act btn-save-srv"
                    OnClientClick="return prepareImage();"
                    OnClick="btnSave_Click" />
                <button type="button" class="btn-act btn-dl" onclick="downloadImage()">Download PNG</button>
                <button type="button" class="btn-act btn-clr" onclick="clearCanvas()">Clear Canvas</button>
            </div>

        </div>
    </div>

</form>

<script type="text/javascript">
    var canvas = document.getElementById('mainCanvas');
    var ctx = canvas.getContext('2d');
    var tool = 'brush';
    var drawing = false;
    var startX = 0, startY = 0;
    var zoom = 1;
    var undoStack = [], redoStack = [];
    var snap = null;
    var recentColors = [];

    function hslToHex(h, s, l) {
        s /= 100;
        l /= 100;
        var c = (1 - Math.abs(2 * l - 1)) * s;
        var x = c * (1 - Math.abs((h / 60) % 2 - 1));
        var m = l - c / 2;
        var r = 0, g = 0, b = 0;

        if (h < 60) { r = c; g = x; b = 0; }
        else if (h < 120) { r = x; g = c; b = 0; }
        else if (h < 180) { r = 0; g = c; b = x; }
        else if (h < 240) { r = 0; g = x; b = c; }
        else if (h < 300) { r = x; g = 0; b = c; }
        else { r = c; g = 0; b = x; }

        var rr = Math.round((r + m) * 255).toString(16).padStart(2, '0');
        var gg = Math.round((g + m) * 255).toString(16).padStart(2, '0');
        var bb = Math.round((b + m) * 255).toString(16).padStart(2, '0');
        return ('#' + rr + gg + bb).toUpperCase();
    }

    function buildExtendedPalette() {
        var colors = [];
        for (var h = 0; h < 360; h += 15) {
            colors.push(hslToHex(h, 78, 50));
            colors.push(hslToHex(h, 62, 62));
        }
        colors = colors.concat([
            '#FFFFFF', '#F5F7FA', '#E9EEF5', '#D6DEE8', '#B8C3D1', '#96A4B4',
            '#6F7F91', '#4F6075', '#34495E', '#1F2D3A', '#000000'
        ]);

        var uniq = {};
        return colors.filter(function (c) {
            if (uniq[c]) return false;
            uniq[c] = true;
            return true;
        });
    }

    var PALETTE = buildExtendedPalette();

    function buildPalette() {
        var g = document.getElementById('paletteGrid');
        g.innerHTML = '';
        PALETTE.forEach(function (c) {
            var s = document.createElement('div');
            s.className = 'pswatch';
            s.style.background = c;
            s.onclick = function () {
                document.getElementById('brushColor').value = c;
                syncHexInput(c);
                addRecent(c);
            };
            g.appendChild(s);
        });
    }
    buildPalette();

    function addRecent(c) {
        recentColors = recentColors.filter(function (x) { return x !== c; });
        recentColors.unshift(c);
        if (recentColors.length > 10) recentColors.pop();
        renderRecent();
    }
    function renderRecent() {
        var r = document.getElementById('recentRow');
        r.innerHTML = '';
        recentColors.forEach(function (c) {
            var d = document.createElement('div');
            d.className = 'rcol';
            d.style.background = c;
            d.onclick = function () {
                document.getElementById('brushColor').value = c;
                syncHexInput(c);
            };
            r.appendChild(d);
        });
    }

    function syncHexInput(c) {
        document.getElementById('hexInput').value = (c || '#000000').toUpperCase();
    }

    function applyHexColor() {
        var hex = document.getElementById('hexInput').value.trim();
        if (hex.charAt(0) !== '#') {
            hex = '#' + hex;
        }
        var isValid = /^#[0-9A-Fa-f]{6}$/.test(hex);
        if (!isValid) {
            alert('Enter valid HEX color like #1A73E8');
            return;
        }
        hex = hex.toUpperCase();
        document.getElementById('brushColor').value = hex;
        syncHexInput(hex);
        addRecent(hex);
    }

    function setTool(t) {
        tool = t;
        document.querySelectorAll('.tool-btn').forEach(function (b) { b.classList.remove('active'); });
        var btn = document.getElementById('btn-' + t);
        if (btn) btn.classList.add('active');
        if (t === 'eraser') canvas.style.cursor = 'cell';
        else if (t === 'text') canvas.style.cursor = 'text';
        else canvas.style.cursor = 'crosshair';
    }

    function getColor() { return document.getElementById('brushColor').value; }
    function getSize() { return parseInt(document.getElementById('brushSize').value); }
    function getOpacity() { return parseInt(document.getElementById('brushOpacity').value) / 100; }
    function getSoft() { return parseInt(document.getElementById('brushSoft').value); }
    function getBStyle() { return document.getElementById('brushStyle').value; }
    function getFSize() { return parseInt(document.getElementById('fontSize').value); }
    function getStroke() { return document.getElementById('strokeStyle').value; }

    function applyDash() {
        var s = getStroke();
        if (s === 'dashed') ctx.setLineDash([12, 6]);
        else if (s === 'dotted') ctx.setLineDash([2, 6]);
        else ctx.setLineDash([]);
    }

    function pt(e) {
        var rect = canvas.getBoundingClientRect();
        return {
            x: (e.clientX - rect.left) / zoom,
            y: (e.clientY - rect.top) / zoom
        };
    }

    function saveState() {
        undoStack.push(canvas.toDataURL());
        if (undoStack.length > 50) undoStack.shift();
        redoStack = [];
    }

    function undo() {
        if (!undoStack.length) return;
        redoStack.push(canvas.toDataURL());
        loadImgState(undoStack.pop());
    }
    function redo() {
        if (!redoStack.length) return;
        undoStack.push(canvas.toDataURL());
        loadImgState(redoStack.pop());
    }
    function loadImgState(src) {
        var img = new Image();
        img.onload = function () {
            ctx.clearRect(0, 0, canvas.width, canvas.height);
            ctx.drawImage(img, 0, 0);
        };
        img.src = src;
    }

    function clearCanvas() {
        if (!confirm('Clear the canvas? All drawing will be lost.')) return;
        saveState();
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        ctx.fillStyle = '#fff';
        ctx.fillRect(0, 0, canvas.width, canvas.height);
    }

    canvas.addEventListener('mousedown', function (e) {
        if (e.button !== 0) return;
        var p = pt(e);
        startX = p.x; startY = p.y;
        drawing = true;
        addRecent(getColor());

        if (tool === 'fill') {
            saveState();
            floodFill(Math.round(p.x), Math.round(p.y), getColor());
            drawing = false;
            return;
        }
        if (tool === 'text') {
            var txt = prompt('Enter text / label:');
            if (txt) {
                saveState();
                ctx.save();
                ctx.globalAlpha = getOpacity();
                ctx.fillStyle = getColor();
                ctx.font = 'bold ' + getFSize() + 'px Muli, sans-serif';
                ctx.fillText(txt, p.x, p.y);
                ctx.restore();
            }
            drawing = false;
            return;
        }
        if (tool === 'brush' || tool === 'eraser') {
            saveState();
            ctx.beginPath();
            ctx.moveTo(p.x, p.y);
        }
        if (tool === 'line' || tool === 'rect' || tool === 'circle' || tool === 'arrow') {
            snap = ctx.getImageData(0, 0, canvas.width, canvas.height);
        }
    });

    canvas.addEventListener('mousemove', function (e) {
        var p = pt(e);
        document.getElementById('coordLabel').innerText = 'x: ' + Math.round(p.x) + ', y: ' + Math.round(p.y);
        if (!drawing) return;

        var color = getColor();
        var size = getSize();
        var op = getOpacity();
        var soft = getSoft();

        if (tool === 'brush') {
            ctx.save();
            ctx.globalAlpha = op;
            var bstyle = getBStyle();
            if (bstyle === 'spray') {
                ctx.fillStyle = color;
                for (var i = 0; i < 25; i++) {
                    var rx = (Math.random() - 0.5) * size * 2;
                    var ry = (Math.random() - 0.5) * size * 2;
                    ctx.beginPath();
                    ctx.arc(p.x + rx, p.y + ry, 1.2, 0, Math.PI * 2);
                    ctx.fill();
                }
            } else {
                ctx.lineCap = (bstyle === 'square') ? 'butt' : 'round';
                ctx.lineJoin = 'round';
                ctx.strokeStyle = color;
                ctx.lineWidth = size;
                if (soft > 0) { ctx.shadowBlur = soft; ctx.shadowColor = color; }
                ctx.lineTo(p.x, p.y);
                ctx.stroke();
                ctx.beginPath();
                ctx.moveTo(p.x, p.y);
            }
            ctx.restore();

        } else if (tool === 'eraser') {
            ctx.save();
            ctx.globalCompositeOperation = 'destination-out';
            ctx.lineWidth = size * 2;
            ctx.lineCap = 'round';
            ctx.lineJoin = 'round';
            ctx.strokeStyle = 'rgba(0,0,0,1)';
            ctx.lineTo(p.x, p.y);
            ctx.stroke();
            ctx.beginPath();
            ctx.moveTo(p.x, p.y);
            ctx.restore();

        } else if (snap && (tool === 'line' || tool === 'rect' || tool === 'circle' || tool === 'arrow')) {
            ctx.putImageData(snap, 0, 0);
            ctx.save();
            ctx.globalAlpha = op;
            ctx.strokeStyle = color;
            ctx.lineWidth = size;
            ctx.lineCap = 'round';
            ctx.lineJoin = 'round';
            applyDash();

            var filled = document.getElementById('shapeFill').checked;
            var fcolor = document.getElementById('fillColor').value;

            if (tool === 'line') {
                ctx.beginPath();
                ctx.moveTo(startX, startY);
                ctx.lineTo(p.x, p.y);
                ctx.stroke();

            } else if (tool === 'rect') {
                var w = p.x - startX;
                var h = p.y - startY;
                if (filled) { ctx.fillStyle = fcolor; ctx.fillRect(startX, startY, w, h); }
                ctx.strokeRect(startX, startY, w, h);

            } else if (tool === 'circle') {
                var rx = Math.abs(p.x - startX) / 2;
                var ry = Math.abs(p.y - startY) / 2;
                var cx = startX + (p.x - startX) / 2;
                var cy = startY + (p.y - startY) / 2;
                ctx.beginPath();
                ctx.ellipse(cx, cy, rx, ry, 0, 0, Math.PI * 2);
                if (filled) { ctx.fillStyle = fcolor; ctx.fill(); }
                ctx.stroke();

            } else if (tool === 'arrow') {
                drawArrow(startX, startY, p.x, p.y, color, size);
            }
            ctx.restore();
        }
    });

    canvas.addEventListener('mouseup', function (e) {
        if (!drawing) return;
        drawing = false;
        if (tool === 'line' || tool === 'rect' || tool === 'circle' || tool === 'arrow') {
            saveState();
            snap = null;
        }
        ctx.beginPath();
    });

    canvas.addEventListener('mouseleave', function () {
        if (drawing && (tool === 'brush' || tool === 'eraser')) {
            drawing = false;
            ctx.beginPath();
        }
    });

    function drawArrow(fx, fy, tx, ty, color, lw) {
        var hl = 14 + lw;
        var angle = Math.atan2(ty - fy, tx - fx);
        ctx.beginPath();
        ctx.moveTo(fx, fy);
        ctx.lineTo(tx, ty);
        ctx.stroke();
        ctx.setLineDash([]);
        ctx.beginPath();
        ctx.moveTo(tx, ty);
        ctx.lineTo(tx - hl * Math.cos(angle - Math.PI / 6), ty - hl * Math.sin(angle - Math.PI / 6));
        ctx.lineTo(tx - hl * Math.cos(angle + Math.PI / 6), ty - hl * Math.sin(angle + Math.PI / 6));
        ctx.closePath();
        ctx.fillStyle = color;
        ctx.fill();
    }

    function floodFill(x, y, fillHex) {
        var imgData = ctx.getImageData(0, 0, canvas.width, canvas.height);
        var data = imgData.data;
        var w = canvas.width;
        var h = canvas.height;
        var si = (y * w + x) * 4;
        var sr = data[si], sg = data[si + 1], sb = data[si + 2], sa = data[si + 3];
        var fr = parseInt(fillHex.slice(1, 3), 16);
        var fg = parseInt(fillHex.slice(3, 5), 16);
        var fb = parseInt(fillHex.slice(5, 7), 16);
        if (sr === fr && sg === fg && sb === fb) return;
        var tol = 35;
        function match(i) {
            return Math.abs(data[i] - sr) + Math.abs(data[i + 1] - sg) +
                   Math.abs(data[i + 2] - sb) + Math.abs(data[i + 3] - sa) <= tol * 4;
        }
        function setpx(i) { data[i] = fr; data[i + 1] = fg; data[i + 2] = fb; data[i + 3] = 255; }
        var queue = [[x, y]];
        var visited = new Uint8Array(w * h);
        visited[y * w + x] = 1;
        while (queue.length) {
            var cell = queue.pop();
            var cx = cell[0], cy = cell[1];
            var ci = (cy * w + cx) * 4;
            if (!match(ci)) continue;
            setpx(ci);
            var nb = [[cx - 1, cy], [cx + 1, cy], [cx, cy - 1], [cx, cy + 1]];
            for (var i = 0; i < nb.length; i++) {
                var nx = nb[i][0], ny = nb[i][1];
                if (nx >= 0 && nx < w && ny >= 0 && ny < h && !visited[ny * w + nx]) {
                    visited[ny * w + nx] = 1;
                    queue.push([nx, ny]);
                }
            }
        }
        ctx.putImageData(imgData, 0, 0);
    }

    document.getElementById('imgUpload').addEventListener('change', function (e) {
        var file = e.target.files[0];
        if (!file) return;
        var reader = new FileReader();
        reader.onload = function () {
            var img = new Image();
            img.onload = function () {
                canvas.width = img.width;
                canvas.height = img.height;
                ctx.fillStyle = '#fff';
                ctx.fillRect(0, 0, canvas.width, canvas.height);
                ctx.drawImage(img, 0, 0);
                document.getElementById('canvasMeta').innerText = img.width + ' x ' + img.height + 'px';
                document.getElementById('szLabel').innerText = img.width + ' x ' + img.height;
                undoStack = []; redoStack = [];
            };
            img.src = reader.result;
        };
        reader.readAsDataURL(file);
    });

    function zoomIn() { zoom = Math.min(zoom + 0.15, 5); applyZoom(); }
    function zoomOut() { zoom = Math.max(zoom - 0.15, 0.15); applyZoom(); }
    function zoomReset() { zoom = 1; applyZoom(); }
    function applyZoom() {
        var cw = document.getElementById('canvasWrap');
        cw.style.transform = 'scale(' + zoom + ')';
        cw.style.transformOrigin = 'top left';
        document.getElementById('zoomLabel').innerText = Math.round(zoom * 100) + '%';
    }

    document.addEventListener('keydown', function (e) {
        if (e.ctrlKey && e.key === 'z') { e.preventDefault(); undo(); }
        if (e.ctrlKey && e.key === 'y') { e.preventDefault(); redo(); }
        if (!e.ctrlKey && !e.altKey) {
            if (e.key === 'b') setTool('brush');
            if (e.key === 'e') setTool('eraser');
            if (e.key === 'f') setTool('fill');
            if (e.key === 'l') setTool('line');
            if (e.key === 'r') setTool('rect');
            if (e.key === 'c') setTool('circle');
            if (e.key === 't') setTool('text');
            if (e.key === 'a') setTool('arrow');
        }
    });

    function downloadImage() {
        var link = document.createElement('a');
        link.download = 'mrm-paint-design.png';
        link.href = canvas.toDataURL('image/png');
        link.click();
    }

    function prepareImage() {
        document.getElementById('<%= hfImageData.ClientID %>').value = canvas.toDataURL('image/png');
        return true;
    }

    // init
    ctx.fillStyle = '#fff';
    ctx.fillRect(0, 0, canvas.width, canvas.height);
    syncHexInput(document.getElementById('brushColor').value);

    document.getElementById('brushColor').addEventListener('input', function () {
        syncHexInput(this.value);
        addRecent(this.value.toUpperCase());
    });
</script>

</body>
</html>
