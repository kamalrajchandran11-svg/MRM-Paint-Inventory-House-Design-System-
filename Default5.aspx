<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default5.aspx.cs" Inherits="Default5" EnablePageMethods="true" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Paint on Image (Mouse Drawing)</title>
    <style>
        canvas {
            border: 1px solid #333;
            cursor: crosshair;
        }
    </style>
</head>
<body>

<form id="form1" runat="server">

    <h2>Paint on Image (Mouse Drawing)</h2>

    <input type="file" id="imgUpload" accept="image/*" /><br /><br />

    Color:
    <input type="color" id="brushColor" value="#ff0000" />

    Brush Size:
    <input type="range" id="brushSize" min="1" max="20" value="5" />

    <br /><br />

    <canvas id="canvas"></canvas>

    <br /><br />
    <button type="button" onclick="saveImage()">Save Image</button>

</form>

<script>
    const canvas = document.getElementById("canvas");
    const ctx = canvas.getContext("2d");
    const imgInput = document.getElementById("imgUpload");

    let painting = false;
    let img = new Image();

    imgInput.addEventListener("change", function (e) {
        const file = e.target.files[0];
        const reader = new FileReader();

        reader.onload = function () {
            img.src = reader.result;
        };
        reader.readAsDataURL(file);
    });

    img.onload = function () {
        canvas.width = img.width;
        canvas.height = img.height;
        ctx.drawImage(img, 0, 0);
    };

    function startPaint(e) {
        painting = true;
        ctx.beginPath();
        ctx.moveTo(e.offsetX, e.offsetY);
    }

    function drawPaint(e) {
        if (!painting) return;

        ctx.strokeStyle = document.getElementById("brushColor").value;
        ctx.lineWidth = document.getElementById("brushSize").value;
        ctx.lineCap = "round";

        ctx.lineTo(e.offsetX, e.offsetY);
        ctx.stroke();
    }

    function stopPaint() {
        painting = false;
        ctx.closePath();
    }

    canvas.addEventListener("mousedown", startPaint);
    canvas.addEventListener("mousemove", drawPaint);
    canvas.addEventListener("mouseup", stopPaint);
    canvas.addEventListener("mouseleave", stopPaint);

    function saveImage() {
        const imageData = canvas.toDataURL("image/png");

        PageMethods.SavePaintedImage(
            imageData,
            function (msg) {
                alert(msg);
            },
            function (err) {
                alert("ERROR: " + err.get_message());
            }
        );
    }
</script>

</body>
</html>
