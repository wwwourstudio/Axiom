#version 430
in vec3 v_pos;
in vec3 v_norm;
uniform mat4 model;
uniform mat4 vp;
out vec3 world;
out vec3 normal;
void main(){ vec4 p=model*vec4(v_pos,1); world=p.xyz; normal=normalize(transpose(inverse(mat3(model)))*v_norm); gl_Position=vp*p; }
