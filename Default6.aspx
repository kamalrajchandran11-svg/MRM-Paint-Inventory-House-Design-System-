<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default6.aspx.cs" Inherits="Default6" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html>
<head>
    <title>Free Paint on Image</title>
    <style>
        canvas {
            border: 1px solid #333;
            cursor: crosshair;
        }
    </style>
</head>
<body>

<h2>Paint on Image (Mouse Drawing)</h2>

<input type="file" id="imgUpload" accept="image/*"><br><br>

Color:
<input type="color" id="brushColor" value="#ff0000">

Brush Size:
<input type="range" id="brushSize" min="1" max="20" value="5">

<br><br>
<button onclick="saveImage()">Save Image</button>

<canvas id="canvas"></canvas>

<script>
function saveImage() {
    const canvas = document.getElementById("canvas");
    const imageData = canvas.toDataURL("image/png");

    fetch("saveImage.aspx", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ imageBase64: imageData })
    })
    .then(res => res.text())
    .then(msg => alert(msg));
}
</script>
<canvas id="canvas"></canvas>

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

        ctx.lineWidth = document.getElementById("brushSize").value;
        ctx.lineCap = "round";
        ctx.strokeStyle = document.getElementById("brushColor").value;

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
</script>

</body>
</html>
