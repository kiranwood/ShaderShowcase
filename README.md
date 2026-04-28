# Shaders Showcase

**PG29 Rendering and Shaders**

## About the Project

This project is to show my understanding of renderinng and shaders by creating multiple shaders and effects in Unity.

### What I did:

There are 6 different scenes in the project, showcasing different shaders or post processing effects.

**Vertex Shader**
- For the vertex shader I created a simple shader that moves the vertexes of an object in a wave motion. Users can change the wave length, speed and frequency. The wave can also speed up / increase frequency based on the distance of the camera. This can be toggled off and on.

**Fragment Shader**
- For the fragment shader I created a shader that splits an object into horizontal or vertical lines. There is alpha clipping between the lines and it is double sided. I also added a vignette with colour on top of the shader. The size of the vignette, line width, line space and whether the lines are horizontal or vertical can be altered.

**Post-Processing**
- I created a scene with both a spot and point light. The scene is completely dark to allow the user to focus on the lights shown. There are 2 objects a cube and a sphere to show shadows inside the world. The lighting is mixed with some realtime and baked. There is also a global volume that includes bloom, color adjustments, depth of field, vignette, chromantic aberration and film grain.

**Item Shader**
- I created a shader that allows the user to see through objects if the camera is too close. This is helpful for walls, furniture or any object that may be blocking something. There is also a bit of noise added to make it more interesting. Users can choose the minimum opacity and the distance it takes until it starts to fade.

**Environment Shader**
- I decided to make a water shader. I change the vertexes to create some wwaves as well as add 3 different layers to create the moving colours for the water. Users can change the cell density for all of the layers, the wave strength and alter the colours.

**Creative Showcase**
- For the creative showcase I decided to add in multiple of the shaders inside one scene. I added in the water shader to create an ocean and placed cubes to create a beach. On the beach I included rocks that have the item shader, so when the camera moves closer they become transparent. I added a campfire and created the fire using the vertex shader. I added in spot lights for a lamp and the light from the campfire. Lastly I added in a global volume that has a film grain and shadow midtones highlights.

## How to use

**Step 1:** Make sure to have Unity installed. Version 6000.3.8f1.

**Step 2:** Download the project from the repository, or by cloning the repository to your desktop.

**Step 3:** Open the project from Unity Hub