shader_type spatial;
render_mode unshaded;
varying vec3 world_pos;
void vertex() {
 world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}
void fragment() {
 vec2 p = world_pos.xz;
 float wave = sin(p.x*1.1 + p.y*0.65 + TIME*0.8)*0.5 + sin(p.y*1.7-p.x*0.4-TIME*0.6)*0.5;
 float shore = 1.0-smoothstep(15.0,23.0,length(p));
 vec3 deep = vec3(0.10,0.36,0.53);
 vec3 shallow = vec3(0.20,0.69,0.67);
 vec3 water = mix(deep,shallow,shore);
 float foam = (1.0-smoothstep(0.08,0.45,abs(length(p)-15.9+wave*0.25)))*0.65;
 ALBEDO = mix(water+wave*0.035,vec3(0.82,0.96,0.93),foam);
}
