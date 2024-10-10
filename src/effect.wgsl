struct ShaderParams {
    offsetX: f32,
    offsetY: f32,
    opacity: f32,
    color: vec3<f32>,
};

%%SAMPLERFRONT_BINDING%% var samplerFront: sampler;
%%TEXTUREFRONT_BINDING%% var textureFront: texture_2d<f32>;
%%SHADERPARAMS_BINDING%% var<uniform> shaderParams: ShaderParams;

%%FRAGMENTINPUT_STRUCT%%
%%FRAGMENTOUTPUT_STRUCT%%

%%C3PARAMS_STRUCT%%
%%C3_UTILITY_FUNCTIONS%%

@fragment
fn main(input : FragmentInput) -> FragmentOutput {
    // Convert the angle to radians
    let pixelSize = c3_getPixelSize(textureFront);

    // Calculate the shadow offset based on the viewport size
    let offset = vec2<f32>(pixelSize.x * shaderParams.offsetX,
                        pixelSize.y * shaderParams.offsetY) * c3Params.layerScale;
    
    let sampledCoord = input.fragUV - offset; 
    
    var shadow = textureSample(textureFront, samplerFront, sampledCoord);

    shadow.a *= shaderParams.opacity;

    // Set base shadow color to black
    shadow = vec4<f32>(shaderParams.color, shadow.a);
    
    // Get the original color
    let col = textureSample(textureFront, samplerFront, input.fragUV);

    // Combine shadow with the sprite
    let shadowColor = mix(col, shadow, shadow.a);

    var output: FragmentOutput;
    // Final color
    output.color = mix(shadowColor, col, col.a);
    return output;
}