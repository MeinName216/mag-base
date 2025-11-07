## Introduction
This simple OpenSCAD script can be used to generate magnetizable miniature bases for tabletop games.

It is very customizable, supporting round, oval and rectangular bases of any size.

Optionally, one or more recesses can be added at the bottom to allow for round magnets of configurable size to be inserted later.

## Setup
 - [Download and install OpenSCAD](https://openscad.org/)
 - Clone [the BOSL2 repository](https://github.com/BelfrySCAD/BOSL2) into the "\*YOUR_OPENSCAD_DIR\*/libraries" folder
 - Download the mag-base.scad script (location doesn't matter for this one)
 - Open the script using OpenSCAD

## Usage
You'll be greeted with a render of a round base.<br>
<img width="1918" height="702" alt="Screenshot1" src="https://github.com/user-attachments/assets/450beefb-9482-473f-8708-d4a7a1ae1471" />

In the left-hand side window, you'll see the code of this script.<br>
At the top, there are severable customizable variables for you to set.<br>
Each variable is accompanied by a comment in green, explaining what it does.<br>

### Choosing a shape
First, you'll want to set the shape of your base. At the moment, there are the shapes "circle", "oval" and "rectangle" available.<br>
The generation will fail if this variable is not set to either one of those three exact values.<br>
In this example, I will choose an "oval" shape.<br>
<img width="747" height="185" alt="Screenshot3" src="https://github.com/user-attachments/assets/442c4ca5-9162-4884-a962-e025caccad39" />

### Setting dimensions
After you have chosen your shape, you can set the relevant dimensions for that shape, as well as the height of your base.<br>
You can ignore the variables corresponding to shapes you have not chosen. They won't be relevant.<br>
I will choose a length of 75mm and a width of 42mm, and leave the height of the base at the default 4mm.<br>
<img width="736" height="371" alt="Screenshot4" src="https://github.com/user-attachments/assets/8f29f874-f347-4c97-b843-198cf7bdfcee" />

### Setting magnets
Last, you can set how many magnets you want to insert into your base and which diameter you'd like.<br>
Currently, only round magnets and only magnets of identical size are supported.<br>
In my example, i would like to have four 5mm magnets of 2mm height in my base.<br>
<img width="736" height="178" alt="Screenshot5" src="https://github.com/user-attachments/assets/233bd32c-c301-4e6c-9407-c60214d688d9" />

### Previewing, rendering and exporting
OpenSCAD offers you a button to preview your changes (marked green), alongside a button to render the code (marked blue), and a button to export the render (marked red).<br>
<img width="406" height="128" alt="Screenshot6" src="https://github.com/user-attachments/assets/22521bda-e1d5-482b-8e17-25a71fa20a55" />

The preview will update the shown shape in the right-hand side window for you to review your changes.<br>
Rendering will create a model from the code.<br>
And exporting will write that model to a file on your hard drive.<br>

Here are two preview angles of my example in this README:<br>
<img width="998" height="633" alt="Screenshot7" src="https://github.com/user-attachments/assets/a1c5921c-a98d-41d9-9f26-3957ce1bd6dd" />
<img width="950" height="652" alt="Screenshot8" src="https://github.com/user-attachments/assets/ebc57003-9a3c-4b54-a3af-ea26137eabc0" />

### Printing
Turn the generated base over in your favorite slicer so the holes face upwards and print your base.<br>
Glue in your magnets afterwards. If you keep polarity in mind, you can glue them all in the same way to make the bases stackable.<br>
Here are pictures of the example base, printed and magnetized:<br>
<img width="1024" height="576" alt="top-view" src="https://github.com/user-attachments/assets/ea23a04e-2c6e-46d7-a21d-ce677f6106f4" />
<img width="1024" height="576" alt="bottom-view" src="https://github.com/user-attachments/assets/293f8362-ddc3-48bc-920e-616ef8d4c324" />
