#version 430
in vec3 world;
in vec3 normal;
uniform vec3 base;
uniform float material;
layout(location=0) out vec4 g_pos;
layout(location=1) out vec4 g_norm;
layout(location=2) out vec4 g_color;
void main(){g_pos=vec4(world,1);g_norm=vec4(normalize(normal),material);g_color=vec4(base,1);}
