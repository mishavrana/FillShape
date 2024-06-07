import Foundation

class Settings {
    static var name = "PlinShape"
    static var description = """
<!DOCTYPE html>
<html>
<head>
    <style>
        body {
            font-family: 'Inter-Light', sans-serif;
            font-size: 14px;
            color: white;
        }
        .bold {
            font-family: 'Inter-Bold', sans-serif;
            font-size: 14px;
            color: white;
        }
    </style>
</head>
<body>
    Welcome to the engaging world of puzzles! In \(name), your task is to fill the outlines of various objects with balls of different sizes. Let's briefly go over how to play:<br><br>
                           
    <span class="bold">1. Choose an Object:</span><br>
    Select the object you want to fill. You'll start with simple shapes and gradually move on to more complex and interesting objects.<br><br>
                           
    <span class="bold">2. Select a Ball:</span><br>
    Once you've chosen the object, select the size of the ball you want to use. You have three options: small, medium, and large.<br><br>
                           
    <span class="bold">3. Fill the Object:</span><br>
    Click the button for the chosen ball size to drop it into the object's outline. Try to fill the outline so that the balls fit completely inside and don't overlap.<br><br>
                           
    <span class="bold">4. Keep Playing:</span><br>
    After successfully filling the object, move on to the next level to test your skills on new and more challenging objects.<br>
</body>
</html>
"""
}
