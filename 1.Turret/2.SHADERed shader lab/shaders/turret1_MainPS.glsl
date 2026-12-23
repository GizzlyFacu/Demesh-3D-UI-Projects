
#version 330
in vec4 color;
out vec4 outColor;
layout(location = 1) out vec4 renderTexture;  // Esta es la salida vinculada a la RT


void main() {
    //outColor  = color;
    renderTexture = color;
}
