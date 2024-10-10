#version 300 es
precision highp float;

in vec2 vTex;
out vec4 fragColor;
uniform sampler2D samplerFront;
uniform mediump vec2 pixelSize;
uniform mediump float layerScale;
uniform mediump float layerAngle;

uniform float uOffsetX;
uniform float uOffsetY;
uniform float uOpacity;
uniform vec3  uColor;

void main(void) {
    // Convert the angle to radians

    // Calculate the shadow offset based on the pixel size
    vec2 offset = vec2(pixelSize.x * uOffsetX, pixelSize.y * -uOffsetY) * layerScale;

    vec2 sampledCoord = vTex - offset; 
    vec4 shadow = texture(samplerFront, sampledCoord);
    shadow.a *= uOpacity;

    // Set base shadow color to black (hue = 180)
    shadow.rgb = uColor;

    // Get the original color
    vec4 col = texture(samplerFront, vTex);

    // Combine shadow with the sprite
    vec4 shadowColor = mix(col, shadow, shadow.a); 

    // Final color
    fragColor = mix(shadowColor, col, col.a);
}
