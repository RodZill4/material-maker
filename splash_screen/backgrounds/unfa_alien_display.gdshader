shader_type canvas_item;

render_mode unshaded, blend_mix;

uniform vec3 uv1_scale = vec3(1.0, 1.0, 1.0);
uniform vec3 uv1_offset = vec3(0.0, 0.0, 0.0);
uniform float variation = 0.0;
varying float elapsed_time;
void vertex() {
	elapsed_time = TIME;
	UV = UV*uv1_scale.xy+uv1_offset.xy;
}
float dot2(vec2 x) {
	return dot(x, x);
}
float rand(vec2 x) {
	return fract(cos(mod(dot(x, vec2(13.9898, 8.141)), 3.14)) * 43758.5);
}
vec2 rand2(vec2 x) {
	return fract(cos(mod(vec2(dot(x, vec2(13.9898, 8.141)),
							  dot(x, vec2(3.4562, 17.398))), vec2(3.14))) * 43758.5);
}
vec3 rand3(vec2 x) {
	return fract(cos(mod(vec3(dot(x, vec2(13.9898, 8.141)),
							  dot(x, vec2(3.4562, 17.398)),
							  dot(x, vec2(13.254, 5.867))), vec3(3.14))) * 43758.5);
}
float param_rnd(float minimum, float maximum, float seed) {
	return minimum+(maximum-minimum)*rand(vec2(seed));
}
float param_rndi(float minimum, float maximum, float seed) {
	return floor(param_rnd(minimum, maximum + 1.0, seed));
}
vec3 rgb2hsv(vec3 c) {
	vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
	vec4 p = c.g < c.b ? vec4(c.bg, K.wz) : vec4(c.gb, K.xy);
	vec4 q = c.r < p.x ? vec4(p.xyw, c.r) : vec4(c.r, p.yzx);
	float d = q.x - min(q.w, q.y);
	float e = 1.0e-10;
	return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}
vec3 hsv2rgb(vec3 c) {
	vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
	vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
	return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}
const float p_o899258788452_hue = -0.600000000;
const float p_o899258788452_saturation = 1.000000000;
const float p_o899258788452_value = 1.000000000;
const float p_o885300144959_amount1 = 1.000000000;
const float p_o885283367744_cx = 0.000000000;
const float p_o885283367744_cy = 0.000000000;
const float p_o885753129770_value = 0.500000000;
const float p_o885753129770_width = 0.410000000;
uniform sampler2D texture_1;
const float texture_1_size = 256.000000000;
const float p_o885568580402_hue = 0.600000000;
const float p_o885568580402_saturation = 1.713783000;
const float p_o885568580402_value = 1.000000000;
const float p_o885316922174_amount1 = 0.000000000;
const float p_o885333699389_color = 2.000000000;
const float seed_o885233036099 = 0.000000000;
const float p_o885233036099_sx = 1.000000000;
const float p_o885233036099_sy = 1.000000000;
const float p_o885233036099_rotate = 0.000000000;
const float p_o885233036099_scale = 0.000000000;
const float seed_o886055119648 = 0.000000000;
const float p_o886055119648_sx = 1.000000000;
const float p_o886055119648_sy = 1.000000000;
const float p_o886055119648_rotate = 0.000000000;
const float p_o886055119648_scale = 0.000000000;
const float p_o896305998451_default_in1 = 0.000000000;
const float p_o896305998451_default_in2 = 0.000000000;
const float p_o896205335160_amount = 1.000000000;
const float p_o896238889591_default_in1 = 0.000000000;
const float p_o896238889591_default_in2 = 0.000000000;
const float p_o896272444021_color = 0.000000000;
const float p_o896255666806_color = 1.000000000;
const float p_o896289221236_default_in1 = 0.000000000;
const float p_o896289221236_default_in2 = 0.000000000;
const float p_o896222112377_amount = 1.000000000;
const float p_o886424218396_amount1 = 1.000000000;
const float p_o886424218396_amount2 = 1.000000000;
const float p_o886424218396_amount3 = 1.000000000;
const float p_o893906856596_value = 0.470000000;
const float p_o893906856596_width = 0.010000000;
const float p_o893906856596_contrast = 0.230000000;
const float p_o893705530016_translate_x = 0.000000000;
const float p_o893705530016_translate_y = 0.000000000;
const float p_o893705530016_rotate = 60.000000000;
const float p_o893705530016_scale_x = 1.000000000;
const float p_o893705530016_scale_y = 1.000000000;
const float seed_o893940411026 = 0.174753398;
const float p_o893940411026_edgecolor = 1.000000000;
const float p_o893923633811_repeat = 1.000000000;
const float p_o893923633811_rows = 4.000000000;
const float p_o893923633811_columns = 4.000000000;
const float p_o893923633811_row_offset = 0.000000000;
const float p_o893923633811_mortar = 0.000000000;
const float p_o893923633811_bevel = 0.000000000;
const float p_o893923633811_round = 0.000000000;
const float p_o893923633811_corner = 0.300000000;
const float p_o886675876613_default_in1 = 0.000000000;
const float p_o886675876613_default_in2 = 0.000000000;
const float p_o886692653828_value = 0.430000000;
const float p_o886692653828_width = 0.040000000;
const float p_o886692653828_contrast = 1.000000000;
const float p_o893789416091_default_in1 = 0.000000000;
const float p_o893789416091_default_in2 = 0.000000000;
const float p_o893822970521_value = 0.210000000;
const float p_o893822970521_width = 0.300000000;
const float p_o893822970521_contrast = 1.000000000;
const float p_o886575213323_default_in1 = 0.000000000;
const float p_o886575213323_default_in2 = 0.000000000;
const float p_o886524881678_default_in1 = 0.000000000;
const float p_o886524881678_default_in2 = 4.470000000;
const float p_o886541658893_default_in1 = 0.000000000;
const float p_o886541658893_default_in2 = 14.690000000;
const float p_o893839747736_default_in1 = 0.000000000;
const float p_o893839747736_default_in2 = 0.000000000;
const float p_o886625544968_default_in1 = 0.000000000;
const float p_o886625544968_default_in2 = 0.000000000;
const float seed_o886642322183 = 0.000000000;
const float p_o886642322183_scale_x = 1.000000000;
const float p_o886642322183_scale_y = 1024.000000000;
const float p_o886642322183_smoothness = 0.000000000;
const float p_o886642322183_interpolation = 0.100000000;
const float p_o886508104463_default_in1 = 0.000000000;
const float p_o886508104463_default_in2 = 0.000000000;
const float p_o886491327248_default_in1 = 0.000000000;
const float p_o886491327248_default_in2 = -0.670000000;
const float p_o886558436108_default_in1 = 0.000000000;
const float p_o886558436108_default_in2 = 39.070000000;
const float p_o886474550033_default_in1 = 0.000000000;
const float p_o886474550033_default_in2 = 15.850000000;
const float p_o886659099398_value = 0.430000000;
const float p_o886659099398_width = 0.090000000;
const float p_o886659099398_contrast = 1.000000000;
const float seed_o885937679140 = 0.000000000;
const float p_o885937679140_scale_x = 1.000000000;
const float p_o885937679140_scale_y = 256.000000000;
const float p_o885937679140_smoothness = 0.050000000;
const float p_o885937679140_interpolation = 0.100000000;
const float p_o893755861661_amount1 = 1.000000000;
const float p_o885954456358_value = 0.950000000;
const float p_o885954456358_width = 0.000000000;
const float p_o886440995610_x = 512.000000000;
const float p_o886440995610_y = 512.000000000;
const float p_o886440995610_c = 8.000000000;
const float p_o886440995610_d = 0.000000000;
const float p_o885786684200_translate_x = 0.000000000;
const float p_o885786684200_translate_y = 0.000800000;
const float p_o885786684200_rotate = 0.000000000;
const float p_o885786684200_scale_x = 1.000000000;
const float p_o885786684200_scale_y = 1.000000000;
const float p_o893722307231_amount = -0.650000000;
const float p_o893722307231_center = -1.600000000;
const float p_o884511615839_all = 1.000000000;
const float p_o884511615839_hue = 1.680000000;
const float p_o884511615839_value = 1.000000000;
const float p_o884511615839_saturation = 1.000000000;
const float p_o884461284194_amount1 = 0.210000000;
const float p_o884478061409_default_in2 = 5.000000000;
const float p_o884377398119_translate_y = 0.000000000;
const float p_o884377398119_rotate = 0.000000000;
const float p_o884377398119_scale_x = 4.000000000;
const float p_o884377398119_scale_y = 4.000000000;
const float p_o882766785415_min = 0.750000000;
const float p_o882766785415_max = 1.500000000;
const float p_o882766785415_step = 0.000000000;
const float p_o884427729764_x = 1.000000000;
const float p_o884427729764_y = 8.000000000;
const float p_o884427729764_c = 32.000000000;
const float p_o884427729764_d = 0.000000000;
uniform sampler2D texture_2;
const float texture_2_size = 32.000000000;
const float p_o884410952549_x = 16.000000000;
const float p_o884410952549_y = 8.000000000;
const float p_o884410952549_c = 15.000000000;
const float p_o884410952549_d = -0.340000000;
const float p_o884612279131_translate_x = 0.000000000;
const float p_o884612279131_translate_y = 0.000000000;
const float p_o884612279131_rotate = 0.000000000;
const float p_o884612279131_scale_x = 8.000000000;
const float p_o884612279131_scale_y = 1.000000000;
const float p_o884629056348_value = 0.700000000;
const float p_o884629056348_width = 0.000000000;
const float seed_o884494838624 = 0.000000000;
const float seed_o883974744950 = 0.000000000;
const float p_o883974744950_edgecolor = 1.000000000;
const float p_o883957967735_repeat = 4.000000000;
const float p_o883957967735_rows = 8.000000000;
const float p_o883957967735_columns = 4.000000000;
const float p_o883957967735_row_offset = 0.500000000;
const float p_o883957967735_mortar = 0.050000000;
const float p_o883957967735_bevel = 0.050000000;
const float p_o883957967735_round = 0.000000000;
const float p_o883957967735_corner = 0.300000000;
uniform sampler2D texture_3;
const float texture_3_size = 128.000000000;
const float p_o884645833562_default_in1 = 0.000000000;
const float p_o884645833562_default_in2 = 1.000000000;
const float p_o884662610777_default_in1 = 0.000000000;
const float p_o884662610777_default_in2 = 27.830000000;
const float p_o893671975585_hue = 0.247700000;
const float p_o893671975585_saturation = 1.703550000;
const float p_o893671975585_value = 1.959050000;
const float p_o883941190521_amount1 = 1.000000000;
const float p_o883941190521_amount2 = 0.860000000;
const float p_o893588089514_brightness = 0.380000000;
const float p_o893588089514_contrast = 2.190000000;
const float p_o893269322418_gradient_pos[8] = float[]( 0.070540003, 0.259932995, 0.327273011, 0.417760998, 0.708164990, 0.745455027, 0.827871978, 1.000000000 );
const vec4 p_o893269322418_gradient_col[8] = vec4[]( vec4(1.000000000, 1.000000000, 1.000000000, 1.000000000), vec4(1.000000000, 1.000000000, 1.000000000, 1.000000000), vec4(0.000000000, 0.671387017, 0.781250000, 1.000000000), vec4(0.254099011, 0.769531012, 0.210418999, 1.000000000), vec4(0.044307001, 0.420812994, 0.025781000, 1.000000000), vec4(0.046813998, 0.460938007, 0.000000000, 1.000000000), vec4(1.000000000, 1.000000000, 1.000000000, 1.000000000), vec4(1.000000000, 0.164061993, 0.000000000, 1.000000000) );
const float p_o882733230985_default_in1 = 0.000000000;
const float p_o882733230985_default_in2 = 1.000000000;
const float p_o882716453770_default_in1 = 0.000000000;
const float p_o882716453770_default_in2 = 4.260000000;
const float p_o882481572757_repeat = 1.000000000;
const float p_o882481572757_rows = 8.000000000;
const float p_o882481572757_columns = 1.000000000;
const float p_o882481572757_row_offset = 0.000000000;
const float p_o882481572757_mortar = 0.050000000;
const float p_o882481572757_bevel = 0.050000000;
const float p_o882481572757_round = 0.000000000;
const float p_o882481572757_corner = 0.300000000;
const float p_o883907636090_min = -1.170000000;
const float p_o883907636090_max = 10.000000000;
const float p_o883907636090_step = 0.000000000;
const float p_o882750008200_default_in1 = 0.540000000;
const float p_o882750008200_default_in2 = 0.000000000;
const float p_o884394175334_amount1 = 1.000000000;
const float p_o882515127187_translate_y = 0.000000000;
const float p_o882515127187_rotate = 0.000000000;
const float p_o882515127187_scale_x = 1.000000000;
const float p_o882515127187_scale_y = 1.000000000;
uniform sampler2D texture_4;
const float texture_4_size = 1024.000000000;
const float p_o895198702206_default_in1 = 0.000000000;
const float p_o895198702206_default_in2 = 0.000000000;
const float p_o895098038915_amount = 1.000000000;
const float p_o895131593346_default_in1 = 0.000000000;
const float p_o895131593346_default_in2 = 0.000000000;
const float p_o895165147776_color = 0.000000000;
const float p_o895148370561_color = 1.000000000;
const float p_o895181924991_default_in1 = 0.000000000;
const float p_o895181924991_default_in2 = 0.000000000;
const float p_o895114816132_amount = 1.000000000;
const float p_o894091405961_default_in1 = 0.000000000;
const float p_o894091405961_default_in2 = 0.000000000;
const float p_o893990742671_amount = 1.000000000;
const float p_o894024297101_default_in1 = 0.000000000;
const float p_o894024297101_default_in2 = 0.000000000;
const float p_o894057851531_color = 0.000000000;
const float p_o894041074316_color = 1.000000000;
const float p_o894074628746_default_in1 = 0.000000000;
const float p_o894074628746_default_in2 = 0.000000000;
const float p_o894007519886_amount = 1.000000000;
const float p_o885971233571_amount1 = 1.000000000;
const float p_o885971233571_amount2 = 0.330000000;
const float p_o885971233571_amount3 = 0.060000000;
const float p_o893873302166_value = 0.580000000;
const float p_o893873302166_width = 0.080000000;
const float p_o893873302166_contrast = 0.030000000;
const vec4 p_o893890079381_color = vec4(0.000000000, 1.000000000, 0.000000000, 1.000000000);
const float p_o886709431043_value = 0.260000000;
const float p_o886709431043_width = 0.020000000;
const float p_o886709431043_contrast = 0.000000000;
const float p_o885870570277_amount = 1.500000000;
const float p_o885870570277_eps = 0.135000000;
const float p_o885988010786_size = 32.000000000;
const float p_o885769906985_translate_x = 0.000000000;
const float p_o885769906985_translate_y = 0.000000000;
uniform sampler2D texture_5;
const float texture_5_size = 2048.000000000;
// #globals: adjust_hsv_3 (o899258788452)
vec3 rgb_to_hsv(vec3 c) {
	vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
	vec4 p = c.g < c.b ? vec4(c.bg, K.wz) : vec4(c.gb, K.xy);
	vec4 q = c.r < p.x ? vec4(p.xyw, c.r) : vec4(c.r, p.yzx);
	float d = q.x - min(q.w, q.y);
	float e = 1.0e-10;
	return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}
vec3 hsv_to_rgb(vec3 c) {
	vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
	vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
	return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}
// #globals: blend
vec3 blend_normal(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*c1 + (1.0-opacity)*c2;
}
vec3 blend_dissolve(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	if (rand(uv) < opacity) {
		return c1;
	} else {
		return c2;
	}
}
vec3 blend_multiply(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*c1*c2 + (1.0-opacity)*c2;
}
vec3 blend_screen(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*(1.0-(1.0-c1)*(1.0-c2)) + (1.0-opacity)*c2;
}
float blend_overlay_f(float c1, float c2) {
	return (c1 < 0.5) ? (2.0*c1*c2) : (1.0-2.0*(1.0-c1)*(1.0-c2));
}
vec3 blend_overlay(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*vec3(blend_overlay_f(c1.x, c2.x), blend_overlay_f(c1.y, c2.y), blend_overlay_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
vec3 blend_hard_light(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*0.5*(c1*c2+blend_overlay(uv, c1, c2, 1.0)) + (1.0-opacity)*c2;
}
float blend_soft_light_f(float c1, float c2) {
	return (c2 < 0.5) ? (2.0*c1*c2+c1*c1*(1.0-2.0*c2)) : 2.0*c1*(1.0-c2)+sqrt(c1)*(2.0*c2-1.0);
}
vec3 blend_soft_light(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*vec3(blend_soft_light_f(c1.x, c2.x), blend_soft_light_f(c1.y, c2.y), blend_soft_light_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
float blend_burn_f(float c1, float c2) {
	return (c1==0.0)?c1:max((1.0-((1.0-c2)/c1)),0.0);
}
vec3 blend_burn(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*vec3(blend_burn_f(c1.x, c2.x), blend_burn_f(c1.y, c2.y), blend_burn_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
float blend_dodge_f(float c1, float c2) {
	return (c1==1.0)?c1:min(c2/(1.0-c1),1.0);
}
vec3 blend_dodge(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*vec3(blend_dodge_f(c1.x, c2.x), blend_dodge_f(c1.y, c2.y), blend_dodge_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
vec3 blend_lighten(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*max(c1, c2) + (1.0-opacity)*c2;
}
vec3 blend_darken(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*min(c1, c2) + (1.0-opacity)*c2;
}
vec3 blend_difference(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*clamp(c2-c1, vec3(0.0), vec3(1.0)) + (1.0-opacity)*c2;
}
vec3 blend_additive(vec2 uv, vec3 c1, vec3 c2, float oppacity) {
	return c2 + c1 * oppacity;
}
vec3 blend_addsub(vec2 uv, vec3 c1, vec3 c2, float oppacity) {
	return c2 + (c1 - .5) * 2.0 * oppacity;
}
// #globals: blend2_11 (o885300144959)
float blend_linear_light_f(float c1, float c2) {
	return (c1 + 2.0 * c2) - 1.0;
}
vec3 blend_linear_light(vec2 uv, vec3 c1, vec3 c2, float opacity) {
return opacity*vec3(blend_linear_light_f(c1.x, c2.x), blend_linear_light_f(c1.y, c2.y), blend_linear_light_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
float blend_vivid_light_f(float c1, float c2) {
	return (c1 < 0.5) ? 1.0 - (1.0 - c2) / (2.0 * c1) : c2 / (2.0 * (1.0 - c1));
}
vec3 blend_vivid_light(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*vec3(blend_vivid_light_f(c1.x, c2.x), blend_vivid_light_f(c1.y, c2.y), blend_vivid_light_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
float blend_pin_light_f( float c1, float c2) {
	return (2.0 * c1 - 1.0 > c2) ? 2.0 * c1 - 1.0 : ((c1 < 0.5 * c2) ? 2.0 * c1 : c2);
}
vec3 blend_pin_light(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*vec3(blend_pin_light_f(c1.x, c2.x), blend_pin_light_f(c1.y, c2.y), blend_pin_light_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
float blend_hard_mix_f(float c1, float c2) {
	return floor(c1 + c2);
}
vec3 blend_hard_mix(vec2 uv, vec3 c1, vec3 c2, float opacity) {
		return opacity*vec3(blend_hard_mix_f(c1.x, c2.x), blend_hard_mix_f(c1.y, c2.y), blend_hard_mix_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
float blend_exclusion_f(float c1, float c2) {
	return c1 + c2 - 2.0 * c1 * c2;
}
vec3 blend_exclusion(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	return opacity*vec3(blend_exclusion_f(c1.x, c2.x), blend_exclusion_f(c1.y, c2.y), blend_exclusion_f(c1.z, c2.z)) + (1.0-opacity)*c2;
}
vec3 blend_hue(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	vec3 outcol = c2;
	vec3 hsv, hsv2, tmp;
	hsv2 = rgb_to_hsv(c1);
	if (hsv2.y != 0.0) {
		hsv = rgb_to_hsv(outcol);
		hsv.x = hsv2.x;
		tmp = hsv_to_rgb(hsv);
		outcol = mix(outcol, tmp, opacity);
	}
	return outcol;
}
vec3 blend_saturation(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	float facm = 1.0 - opacity;
	vec3 outcol = c2;
	vec3 hsv, hsv2;
	hsv = rgb_to_hsv(outcol);
	if (hsv.y != 0.0) {
		hsv2 = rgb_to_hsv(c1);
		hsv.y = facm * hsv.y + opacity * hsv2.y;
		outcol = hsv_to_rgb(hsv);
	}
	return outcol;
}
vec3 blend_color(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	float facm = 1.0 - opacity;
	vec3 outcol = c2;
	vec3 hsv, hsv2, tmp;
	hsv2 = rgb_to_hsv(c1);
	if (hsv2.y != 0.0) {
		hsv = rgb_to_hsv(outcol);
		hsv.x = hsv2.x;
		hsv.y = hsv2.y;
		tmp = hsv_to_rgb(hsv);
		outcol = mix(outcol, tmp, opacity);
	}
	return outcol;
}
vec3 blend_value(vec2 uv, vec3 c1, vec3 c2, float opacity) {
	float facm = 1.0 - opacity;
	vec3 hsv, hsv2;
	hsv = rgb_to_hsv(c2);
	hsv2 = rgb_to_hsv(c1);
	hsv.z = facm * hsv.z + opacity * hsv2.z;
	return hsv_to_rgb(hsv);
}
// #globals: scale (o885283367744)
vec2 scale(vec2 uv, vec2 center, vec2 scale) {
	uv -= center;
	uv /= scale;
	uv += center;
	return uv;
}
// #globals: tones_step_4 (o885753129770)
// #globals: graph_5/graph_4/math_8 (o896305998451)
float pingpong(float a, float b)
{
  return (b != 0.0) ? abs(fract((a - b) / (b * 2.0)) * b * 2.0 - b) : 0.0;
}
// #globals: transform2_5 (o893705530016)
vec2 transform2_clamp(vec2 uv) {
	return clamp(uv, vec2(0.0), vec2(1.0));
}
vec2 transform2(vec2 uv, vec2 translate, float rotate, vec2 scale) {
 	vec2 rv;
	uv -= translate;
	uv -= vec2(0.5);
	rv.x = cos(rotate)*uv.x + sin(rotate)*uv.y;
	rv.y = -sin(rotate)*uv.x + cos(rotate)*uv.y;
	rv /= scale;
	rv += vec2(0.5);
	return rv;	
}
// #globals: bricks3_4 (o893923633811)
vec4 brick(vec2 uv, vec2 bmin, vec2 bmax, float mortar, float round_radius, float bevel, float brick_height) {
	float color;
	vec2 size = bmax - bmin;
	float min_size = min(size.x, size.y);
	mortar *= brick_height;
	bevel *= brick_height;
	round_radius *= brick_height;
	vec2 center = 0.5*(bmin+bmax);
	vec2 d = abs(uv-center)-0.5*(size)+vec2(round_radius+mortar);
	color = length(max(d,vec2(0))) + min(max(d.x,d.y),0.0)-round_radius;
	color = clamp(-color/bevel, 0.0, 1.0);
	vec2 tiled_brick_pos = mod(bmin, vec2(1.0, 1.0));
	return vec4(color, center, tiled_brick_pos.x+7.0*tiled_brick_pos.y);
}
vec4 brick_corner_bb(vec2 uv, vec2 bmin, vec2 bmax, float mortar, float corner, float brick_height) {
	vec2 center = 0.5*(bmin + bmax);
	vec2 size = bmax - bmin;
	float max_size = max(size.x, size.y);
	float min_size = min(size.x, size.y);
	mortar *= brick_height;
	corner *= brick_height;
	
	vec2 corner1 = vec2(bmin + mortar);
	vec2 corner2 = vec2(bmax.x - mortar - corner, bmin.y + mortar);
	vec2 corner3 = vec2(bmin.x + mortar, bmax.y - mortar - corner);
	vec2 corner4 = vec2(bmax - mortar - corner);
	vec2 top = uv.x < center.x ? corner1 : corner2;
	vec2 bottom = uv.x < center.x ? corner3 : corner4;
	vec2 positions = uv.y < center.y ? top : bottom;
	return vec4(round(fract(positions)*4096.0)/4096.0, corner, corner);
}
vec4 bricks_rb(vec2 uv, vec2 count, float repeat, float offset) {
	count *= repeat;
	float x_offset = offset*step(0.5, fract(uv.y*count.y*0.5));
	vec2 bmin = floor(vec2(uv.x*count.x-x_offset, uv.y*count.y));
	bmin.x += x_offset;
	bmin /= count;
	return vec4(bmin, bmin+vec2(1.0)/count);
}
vec4 bricks_rb2(vec2 uv, vec2 count, float repeat, float offset) {
	count *= repeat;
	float x_offset = offset*step(0.5, fract(uv.y*count.y*0.5));
	count.x = count.x*(1.0+step(0.5, fract(uv.y*count.y*0.5)));
	vec2 bmin = floor(vec2(uv.x*count.x-x_offset, uv.y*count.y));
	bmin.x += x_offset;
	bmin /= count;
	return vec4(bmin, bmin+vec2(1.0)/count);
}
vec4 bricks_rb3(vec2 uv, vec2 count, float repeat, float offset) {
	vec4 bb = bricks_rb(uv, count, repeat, offset);
	
	if ( (uv.x - bb.x) / (bb.z - bb.x) < 1.0/3.0) {
		bb.z = bb.x + (bb.z - bb.x) / 3.0;
	} else {
		bb.x = bb.x + (bb.z - bb.x) / 3.0;
	}
	return bb;
}
vec4 bricks_hb(vec2 uv, vec2 count, float repeat, float offset) {
	float pc = count.x+count.y;
	float c = pc*repeat;
	vec2 corner = floor(uv*c);
	float cdiff = mod(corner.x-corner.y, pc);
	if (cdiff < count.x) {
		return vec4((corner-vec2(cdiff, 0.0))/c, (corner-vec2(cdiff, 0.0)+vec2(count.x, 1.0))/c);
	} else {
		return vec4((corner-vec2(0.0, pc-cdiff-1.0))/c, (corner-vec2(0.0, pc-cdiff-1.0)+vec2(1.0, count.y))/c);
	}
}
vec4 bricks_bw(vec2 uv, vec2 count, float repeat, float offset) {
	vec2 c = 2.0*count*repeat;
	float mc = max(c.x, c.y);
	vec2 corner1 = floor(uv*c);
	vec2 corner2 = count*floor(repeat*2.0*uv);
	float cdiff = mod(dot(floor(repeat*2.0*uv), vec2(1.0)), 2.0);
	vec2 corner;
	vec2 size;
	if (cdiff == 0.0) {
		corner = vec2(corner1.x, corner2.y);
		size = vec2(1.0, count.y);
	} else {
		corner = vec2(corner2.x, corner1.y);
		size = vec2(count.x, 1.0);
	}
	return vec4(corner/c, (corner+size)/c);
}
vec4 bricks_sb(vec2 uv, vec2 count, float repeat, float offset) {
	vec2 c = (count+vec2(1.0)) * repeat;
	float mc = max(c.x, c.y);
	vec2 corner1 = floor(uv*c);
	vec2 corner2 = (count+vec2(1.0))*floor(repeat*uv);
	vec2 rcorner = corner1 - corner2;
	vec2 corner;
	vec2 size;
	if (rcorner.x == 0.0 && rcorner.y < count.y) {
		corner = corner2;
		size = vec2(1.0, count.y);
	} else if (rcorner.y == 0.0) {
		corner = corner2+vec2(1.0, 0.0);
		size = vec2(count.x, 1.0);
	} else if (rcorner.x == count.x) {
		corner = corner2+vec2(count.x, 1.0);
		size = vec2(1.0, count.y);
	} else if (rcorner.y == count.y) {
		corner = corner2+vec2(0.0, count.y);
		size = vec2(count.x, 1.0);
	} else {
		corner = corner2+vec2(1.0);
		size = vec2(count.x-1.0, count.y-1.0);
	}
	return vec4(corner/c, (corner+size)/c);
}
// #globals: noise_anisotropic_2 (o886642322183)
float anisotropic(vec2 uv, vec2 size, float seed, float smoothness, float interpolation) {
	vec2 seed2 = rand2(vec2(seed, 1.0-seed));
	
	vec2 xy = floor(uv*size);
	vec2 offset = vec2(rand(seed2 + xy.y), 0.0);
	vec2 xy_offset = floor(uv * size + offset );
	float f0 = rand(seed2+mod(xy_offset, size));
	float f1 = rand(seed2+mod(xy_offset+vec2(1.0, 0.0), size));
	float mixer = clamp( (fract(uv.x*size.x+offset.x) -.5) / smoothness + 0.5, 0.0, 1.0 );
	float smooth_mix = smoothstep(0.0, 1.0, mixer);
	float linear = mix(f0, f1, mixer);
	float smoothed = mix(f0, f1, smooth_mix);
	
	return mix(linear, smoothed, interpolation);
}
// #globals: pixelize_3 (o886440995610)
float bayer_matrix(vec2 uv, int rounds) {
	ivec2 iuv = ivec2(uv);
	int b[4] = int[4]( 0, 2, 3, 1 );
	float divisor = 1.0;
	int rv = 0;
	for (int i = 0; i < rounds; ++i) {
		rv *= 4;
		divisor *= 4.0;
		rv += b[(iuv.x%2)+2*(iuv.y%2)];
		iuv >>= 1;
	}
	return float(rv)/divisor;
}
// #globals: custom_uv_2 (o886055119648)
vec2 get_from_tileset(float count, float seed, vec2 uv) {
	return clamp((uv+floor(rand2(vec2(seed))*count))/count, vec2(0.0), vec2(1.0));
}
vec2 old_custom_uv_transform(vec2 uv, vec2 cst_scale, float rnd_rotate, float rnd_scale, vec2 seed) {
	seed = rand2(seed);
	uv -= vec2(0.5);
	float angle = (seed.x * 2.0 - 1.0) * rnd_rotate;
	float ca = cos(angle);
	float sa = sin(angle);
	uv = vec2(ca*uv.x+sa*uv.y, -sa*uv.x+ca*uv.y);
	uv *= (seed.y-0.5)*2.0*rnd_scale+1.0;
	uv /= cst_scale;
	uv += vec2(0.5);
	return uv;
}
vec4 o893269322418_gradient_gradient_fct(float x) {
  if (x < p_o893269322418_gradient_pos[0]) {
	return p_o893269322418_gradient_col[0];
  } else if (x < p_o893269322418_gradient_pos[1]) {
	return mix(p_o893269322418_gradient_col[0], p_o893269322418_gradient_col[1], ((x-p_o893269322418_gradient_pos[0])/(p_o893269322418_gradient_pos[1]-p_o893269322418_gradient_pos[0])));
  } else if (x < p_o893269322418_gradient_pos[2]) {
	return mix(p_o893269322418_gradient_col[1], p_o893269322418_gradient_col[2], ((x-p_o893269322418_gradient_pos[1])/(p_o893269322418_gradient_pos[2]-p_o893269322418_gradient_pos[1])));
  } else if (x < p_o893269322418_gradient_pos[3]) {
	return mix(p_o893269322418_gradient_col[2], p_o893269322418_gradient_col[3], ((x-p_o893269322418_gradient_pos[2])/(p_o893269322418_gradient_pos[3]-p_o893269322418_gradient_pos[2])));
  } else if (x < p_o893269322418_gradient_pos[4]) {
	return mix(p_o893269322418_gradient_col[3], p_o893269322418_gradient_col[4], ((x-p_o893269322418_gradient_pos[3])/(p_o893269322418_gradient_pos[4]-p_o893269322418_gradient_pos[3])));
  } else if (x < p_o893269322418_gradient_pos[5]) {
	return mix(p_o893269322418_gradient_col[4], p_o893269322418_gradient_col[5], ((x-p_o893269322418_gradient_pos[4])/(p_o893269322418_gradient_pos[5]-p_o893269322418_gradient_pos[4])));
  } else if (x < p_o893269322418_gradient_pos[6]) {
	return mix(p_o893269322418_gradient_col[5], p_o893269322418_gradient_col[6], ((x-p_o893269322418_gradient_pos[5])/(p_o893269322418_gradient_pos[6]-p_o893269322418_gradient_pos[5])));
  } else if (x < p_o893269322418_gradient_pos[7]) {
	return mix(p_o893269322418_gradient_col[6], p_o893269322418_gradient_col[7], ((x-p_o893269322418_gradient_pos[6])/(p_o893269322418_gradient_pos[7]-p_o893269322418_gradient_pos[6])));
  }
  return p_o893269322418_gradient_col[7];
}
vec3 o893604866728_input_in(vec2 uv, float _seed_variation_, vec4 _controlled_variation_) {
// #code: pixelize_2 (o884427729764)
vec2 o884427729764_0_uv = floor(((uv)*vec2(p_o884427729764_x, p_o884427729764_y)))+vec2(0.5);
vec3 o884427729764_0_dither = fract(vec3(dot(vec2(171.0, 231.0), o884427729764_0_uv))/vec3(103.0, 71.0, 97.0));
float o882649344910_0 = textureLod(texture_2, fract((o884427729764_0_uv/vec2(p_o884427729764_x, p_o884427729764_y))), 0.0).r;
// #output0: pixelize_2 (o884427729764)
vec3 o884427729764_0_1_rgb = floor(vec3(o882649344910_0)*p_o884427729764_c+p_o884427729764_d*(o884427729764_0_dither))/p_o884427729764_c;
// #code: remap (o882766785415)
float o882766785415_0_x = (dot(o884427729764_0_1_rgb, vec3(1.0))/3.0)*(p_o882766785415_max-p_o882766785415_min);
// #output0: remap (o882766785415)
float o882766785415_0_1_f = p_o882766785415_min+o882766785415_0_x-mod(o882766785415_0_x, max(p_o882766785415_step, 0.00000001));
// #code: pixelize (o884410952549)
vec2 o884410952549_0_uv = floor(((fract(transform2((uv), vec2((elapsed_time / 3.0)*(2.0*o882766785415_0_1_f-1.0), p_o884377398119_translate_y*(2.0*1.0-1.0)), p_o884377398119_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o884377398119_scale_x*(2.0*1.0-1.0), p_o884377398119_scale_y*(2.0*1.0-1.0)))))*vec2(p_o884410952549_x, p_o884410952549_y)))+vec2(0.5);
vec3 o884410952549_0_dither = fract(vec3(dot(vec2(171.0, 231.0), o884410952549_0_uv))/vec3(103.0, 71.0, 97.0));
// #code: bricks3_3 (o883957967735)
vec4 o883957967735_0_rect = bricks_rb((o884410952549_0_uv/vec2(p_o884410952549_x, p_o884410952549_y)), vec2(p_o883957967735_columns, p_o883957967735_rows), p_o883957967735_repeat, p_o883957967735_row_offset);
vec4 o883957967735_0 = brick((o884410952549_0_uv/vec2(p_o884410952549_x, p_o884410952549_y)), o883957967735_0_rect.xy, o883957967735_0_rect.zw, p_o883957967735_mortar*1.0, p_o883957967735_round*1.0, max(0.001, p_o883957967735_bevel*1.0), 1.0 / p_o883957967735_rows);
// #output1: bricks3_3 (o883957967735)
vec4 o883957967735_1_1_fill = round(vec4(fract(o883957967735_0_rect.xy), o883957967735_0_rect.zw - o883957967735_0_rect.xy)*4096.0)/4096.0;
// #code: fill_to_random_grey_4 (o883974744950)
vec4 o883974744950_0_bb = o883957967735_1_1_fill;
// #output0: fill_to_random_grey_4 (o883974744950)
float o883974744950_0_1_f = mix(p_o883974744950_edgecolor, rand(vec2(float((seed_o883974744950+fract(_seed_variation_))), rand(vec2(rand(o883974744950_0_bb.xy), rand(o883974744950_0_bb.zw))))), step(0.0000001, dot(o883974744950_0_bb.zw, vec2(1.0))));
// #code: randomize (o884494838624)
vec3 o884494838624_0_rand = vec3(o883974744950_0_1_f);
// #output0: randomize (o884494838624)
vec3 o884494838624_0_1_rgb = rand3( vec2( float((seed_o884494838624+fract(_seed_variation_))) + o884494838624_0_rand.x, rand( o884494838624_0_rand.yz ) ) );
// #code: tones_step_3 (o884629056348)
vec3 o884629056348_0_false = clamp((vec4(o884494838624_0_1_rgb, 1.0).rgb-vec3(p_o884629056348_value))/max(0.0001, p_o884629056348_width)+vec3(0.5), vec3(0.0), vec3(1.0));
vec3 o884629056348_0_true = vec3(1.0)-o884629056348_0_false;
// #output0: tones_step_3 (o884629056348)
vec4 o884629056348_0_1_rgba = vec4(o884629056348_0_false, vec4(o884494838624_0_1_rgb, 1.0).a);
vec4 o884327066479_0 = textureLod(texture_3, fract((fract(transform2((o884410952549_0_uv/vec2(p_o884410952549_x, p_o884410952549_y)), vec2(p_o884612279131_translate_x*(2.0*1.0-1.0), p_o884612279131_translate_y*(2.0*1.0-1.0)), p_o884612279131_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o884612279131_scale_x*(2.0*(dot((o884629056348_0_1_rgba).rgb, vec3(1.0))/3.0)-1.0), p_o884612279131_scale_y*(2.0*1.0-1.0)))))), 0.0);
// #output0: transform2_3 (o884612279131)
vec4 o884612279131_0_1_rgba = o884327066479_0;
// #output0: pixelize (o884410952549)
vec3 o884410952549_0_1_rgb = floor(((o884612279131_0_1_rgba).rgb)*p_o884410952549_c+p_o884410952549_d*(o884410952549_0_dither))/p_o884410952549_c;
// #output0: transform2_2 (o884377398119)
vec4 o884377398119_0_1_rgba = vec4(o884410952549_0_1_rgb, 1.0);
vec4 o882599013264_0 = textureLod(texture_4, fract((fract(transform2((uv), vec2((elapsed_time / 3.0)*(2.0*o882766785415_0_1_f-1.0), p_o882515127187_translate_y*(2.0*1.0-1.0)), p_o882515127187_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o882515127187_scale_x*(2.0*1.0-1.0), p_o882515127187_scale_y*(2.0*1.0-1.0)))))), 0.0);
// #output0: transform2 (o882515127187)
vec4 o882515127187_0_1_rgba = o882599013264_0;
// #code: blend2_4 (o884394175334)
vec4 o884394175334_0_b = o882515127187_0_1_rgba;
vec4 o884394175334_0_l;
float o884394175334_0_a;
o884394175334_0_l = o884377398119_0_1_rgba;
o884394175334_0_a = p_o884394175334_amount1*1.0;
o884394175334_0_b = vec4(blend_screen((uv), o884394175334_0_l.rgb, o884394175334_0_b.rgb, o884394175334_0_a*o884394175334_0_l.a), min(1.0, o884394175334_0_b.a+o884394175334_0_a*o884394175334_0_l.a));
// #output0: blend2_4 (o884394175334)
vec4 o884394175334_0_1_rgba = o884394175334_0_b;
// #output0: invert_2 (o883924413304)
vec4 o883924413304_0_1_rgba = vec4(vec3(1.0)-o884394175334_0_1_rgba.rgb, o884394175334_0_1_rgba.a);
return ((o883924413304_0_1_rgba).rgb);
}
// #instance: sharpen_3 (o893604866728)
vec3 o893604866728_fct(vec2 uv, float _seed_variation_, vec4 _controlled_variation_) {
	vec2 e = vec2(1.0/512.0, 0.0);
	vec3 rv = 5.0*o893604866728_input_in((uv), _seed_variation_, _controlled_variation_);
	rv -= o893604866728_input_in((uv+e.xy), _seed_variation_, _controlled_variation_);
	rv -= o893604866728_input_in((uv-e.xy), _seed_variation_, _controlled_variation_);
	rv -= o893604866728_input_in((uv+e.yx), _seed_variation_, _controlled_variation_);
	rv -= o893604866728_input_in((uv-e.yx), _seed_variation_, _controlled_variation_);
	return rv;
}
vec4 o886055119648_input_in(vec2 uv, float _seed_variation_, vec4 _controlled_variation_) {
// #output0: graph_5/graph_4/uniform_greyscale_3 (o896272444021)
float o896272444021_0_1_f = p_o896272444021_color;
// #output0: graph_5/graph_4/uniform_greyscale_4 (o896255666806)
float o896255666806_0_1_f = p_o896255666806_color;
// #code: graph_5/graph_4/math (o896238889591)
float o896238889591_0_clamp_false = (1.0-step(o896255666806_0_1_f,o896272444021_0_1_f));
float o896238889591_0_clamp_true = clamp(o896238889591_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_4/math (o896238889591)
float o896238889591_0_1_f = o896238889591_0_clamp_false;
// #code: graph_5/graph_4/blend_2 (o896205335160)
vec4 o896205335160_0_s1 = vec4(vec3(o896255666806_0_1_f), 1.0);
vec4 o896205335160_0_s2 = vec4(vec3(o896272444021_0_1_f), 1.0);
float o896205335160_0_a = p_o896205335160_amount*o896238889591_0_1_f;
// #output0: graph_5/graph_4/blend_2 (o896205335160)
vec4 o896205335160_0_1_rgba = vec4(blend_normal((uv), o896205335160_0_s1.rgb, o896205335160_0_s2.rgb, o896205335160_0_a*o896205335160_0_s1.a), min(1.0, o896205335160_0_s2.a+o896205335160_0_a*o896205335160_0_s1.a));
// #code: graph_5/graph_4/blend (o896222112377)
vec4 o896222112377_0_s1 = vec4(vec3(o896272444021_0_1_f), 1.0);
vec4 o896222112377_0_s2 = vec4(vec3(o896255666806_0_1_f), 1.0);
float o896222112377_0_a = p_o896222112377_amount*o896238889591_0_1_f;
// #output0: graph_5/graph_4/blend (o896222112377)
vec4 o896222112377_0_1_rgba = vec4(blend_normal((uv), o896222112377_0_s1.rgb, o896222112377_0_s2.rgb, o896222112377_0_a*o896222112377_0_s1.a), min(1.0, o896222112377_0_s2.a+o896222112377_0_a*o896222112377_0_s1.a));
// #code: bricks3_4 (o893923633811)
vec4 o893923633811_0_rect = bricks_rb((fract(transform2((uv), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), vec2(p_o893923633811_columns, p_o893923633811_rows), p_o893923633811_repeat, p_o893923633811_row_offset);
vec4 o893923633811_0 = brick((fract(transform2((uv), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), o893923633811_0_rect.xy, o893923633811_0_rect.zw, p_o893923633811_mortar*1.0, p_o893923633811_round*1.0, max(0.001, p_o893923633811_bevel*1.0), 1.0 / p_o893923633811_rows);
// #output1: bricks3_4 (o893923633811)
vec4 o893923633811_1_1_fill = round(vec4(fract(o893923633811_0_rect.xy), o893923633811_0_rect.zw - o893923633811_0_rect.xy)*4096.0)/4096.0;
// #code: fill_to_random_grey_5 (o893940411026)
vec4 o893940411026_0_bb = o893923633811_1_1_fill;
// #output0: fill_to_random_grey_5 (o893940411026)
float o893940411026_0_1_f = mix(p_o893940411026_edgecolor, rand(vec2(float((seed_o893940411026+fract(_seed_variation_))), rand(vec2(rand(o893940411026_0_bb.xy), rand(o893940411026_0_bb.zw))))), step(0.0000001, dot(o893940411026_0_bb.zw, vec2(1.0))));
// #output2: transform2_5 (o893705530016)
vec4 o893705530016_2_1_rgba = vec4(vec3(o893940411026_0_1_f), 1.0);
// #code: tones_range_9 (o893906856596)
float o893906856596_0_step = clamp(((dot((o893705530016_2_1_rgba).rgb, vec3(1.0))/3.0) - (p_o893906856596_value))/max(0.0001, p_o893906856596_width)+0.5, 0.0, 1.0);
float o893906856596_0_false = clamp((min(o893906856596_0_step, 1.0-o893906856596_0_step) * 2.0) / (1.0 - p_o893906856596_contrast), 0.0, 1.0);
float o893906856596_0_true = 1.0-o893906856596_0_false;
// #output0: tones_range_9 (o893906856596)
float o893906856596_0_1_f = o893906856596_0_false;
// #code: tones_range_7 (o893822970521)
float o893822970521_0_step = clamp(((dot((o893705530016_2_1_rgba).rgb, vec3(1.0))/3.0) - (p_o893822970521_value))/max(0.0001, p_o893822970521_width)+0.5, 0.0, 1.0);
float o893822970521_0_false = clamp((min(o893822970521_0_step, 1.0-o893822970521_0_step) * 2.0) / (1.0 - p_o893822970521_contrast), 0.0, 1.0);
float o893822970521_0_true = 1.0-o893822970521_0_false;
// #output0: tones_range_7 (o893822970521)
float o893822970521_0_1_f = o893822970521_0_false;
// #output0: noise_anisotropic_2 (o886642322183)
float o886642322183_0_1_f = anisotropic((fract(transform2((uv), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), vec2(p_o886642322183_scale_x, p_o886642322183_scale_y), (seed_o886642322183+fract(_seed_variation_)), p_o886642322183_smoothness, p_o886642322183_interpolation);
// #output1: transform2_5 (o893705530016)
vec4 o893705530016_1_2_rgba = vec4(vec3(o886642322183_0_1_f), 1.0);
// #output0: uniform_greyscale_3 (o886457772827)
float o886457772827_0_1_f = (elapsed_time / 80.0);
// #code: math_21 (o886625544968)
float o886625544968_0_clamp_false = o886457772827_0_1_f+(dot((o893705530016_1_2_rgba).rgb, vec3(1.0))/3.0);
float o886625544968_0_clamp_true = clamp(o886625544968_0_clamp_false, 0.0, 1.0);
// #output0: math_21 (o886625544968)
float o886625544968_0_1_f = o886625544968_0_clamp_false;
// #code: math_25 (o893839747736)
float o893839747736_0_clamp_false = o886625544968_0_1_f*o893822970521_0_1_f;
float o893839747736_0_clamp_true = clamp(o893839747736_0_clamp_false, 0.0, 1.0);
// #output0: math_25 (o893839747736)
float o893839747736_0_1_f = o893839747736_0_clamp_false;
// #code: math_18 (o886541658893)
float o886541658893_0_clamp_false = o893839747736_0_1_f+p_o886541658893_default_in2;
float o886541658893_0_clamp_true = clamp(o886541658893_0_clamp_false, 0.0, 1.0);
// #output0: math_18 (o886541658893)
float o886541658893_0_1_f = o886541658893_0_clamp_false;
// #code: math_17 (o886524881678)
float o886524881678_0_clamp_false = sin(o886541658893_0_1_f*p_o886524881678_default_in2);
float o886524881678_0_clamp_true = clamp(o886524881678_0_clamp_false, 0.0, 1.0);
// #output0: math_17 (o886524881678)
float o886524881678_0_1_f = o886524881678_0_clamp_false;
// #code: math_19 (o886558436108)
float o886558436108_0_clamp_false = o893839747736_0_1_f+p_o886558436108_default_in2;
float o886558436108_0_clamp_true = clamp(o886558436108_0_clamp_false, 0.0, 1.0);
// #output0: math_19 (o886558436108)
float o886558436108_0_1_f = o886558436108_0_clamp_false;
// #code: math_15 (o886491327248)
float o886491327248_0_clamp_false = sin(o886558436108_0_1_f*p_o886491327248_default_in2);
float o886491327248_0_clamp_true = clamp(o886491327248_0_clamp_false, 0.0, 1.0);
// #output0: math_15 (o886491327248)
float o886491327248_0_1_f = o886491327248_0_clamp_false;
// #code: math_14 (o886474550033)
float o886474550033_0_clamp_false = sin(o893839747736_0_1_f*p_o886474550033_default_in2);
float o886474550033_0_clamp_true = clamp(o886474550033_0_clamp_false, 0.0, 1.0);
// #output0: math_14 (o886474550033)
float o886474550033_0_1_f = o886474550033_0_clamp_false;
// #code: math_16 (o886508104463)
float o886508104463_0_clamp_false = o886474550033_0_1_f/o886491327248_0_1_f;
float o886508104463_0_clamp_true = clamp(o886508104463_0_clamp_false, 0.0, 1.0);
// #output0: math_16 (o886508104463)
float o886508104463_0_1_f = o886508104463_0_clamp_true;
// #code: math_20 (o886575213323)
float o886575213323_0_clamp_false = o886508104463_0_1_f+o886524881678_0_1_f;
float o886575213323_0_clamp_true = clamp(o886575213323_0_clamp_false, 0.0, 1.0);
// #output0: math_20 (o886575213323)
float o886575213323_0_1_f = o886575213323_0_clamp_true;
// #code: math_24 (o893789416091)
float o893789416091_0_clamp_false = o886575213323_0_1_f*o893822970521_0_1_f;
float o893789416091_0_clamp_true = clamp(o893789416091_0_clamp_false, 0.0, 1.0);
// #output0: math_24 (o893789416091)
float o893789416091_0_1_f = o893789416091_0_clamp_true;
// #code: tones_range_5 (o886692653828)
float o886692653828_0_step = clamp((o893789416091_0_1_f - (p_o886692653828_value))/max(0.0001, p_o886692653828_width)+0.5, 0.0, 1.0);
float o886692653828_0_false = clamp((min(o886692653828_0_step, 1.0-o886692653828_0_step) * 2.0) / (1.0 - p_o886692653828_contrast), 0.0, 1.0);
float o886692653828_0_true = 1.0-o886692653828_0_false;
// #output0: tones_range_5 (o886692653828)
float o886692653828_0_1_f = o886692653828_0_false;
// #output0: noise_anisotropic (o885937679140)
float o885937679140_0_1_f = anisotropic((fract(transform2((uv), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), vec2(p_o885937679140_scale_x, p_o885937679140_scale_y), (seed_o885937679140+fract(_seed_variation_)), p_o885937679140_smoothness, p_o885937679140_interpolation);
// #output0: transform2_5 (o893705530016)
vec4 o893705530016_0_3_rgba = vec4(vec3(o885937679140_0_1_f), 1.0);
// #code: tones_range_4 (o886659099398)
float o886659099398_0_step = clamp(((dot((o893705530016_0_3_rgba).rgb, vec3(1.0))/3.0) - (p_o886659099398_value))/max(0.0001, p_o886659099398_width)+0.5, 0.0, 1.0);
float o886659099398_0_false = clamp((min(o886659099398_0_step, 1.0-o886659099398_0_step) * 2.0) / (1.0 - p_o886659099398_contrast), 0.0, 1.0);
float o886659099398_0_true = 1.0-o886659099398_0_false;
// #output0: tones_range_4 (o886659099398)
float o886659099398_0_1_f = o886659099398_0_false;
// #code: math_22 (o886675876613)
float o886675876613_0_clamp_false = o886659099398_0_1_f*o886692653828_0_1_f;
float o886675876613_0_clamp_true = clamp(o886675876613_0_clamp_false, 0.0, 1.0);
// #output0: math_22 (o886675876613)
float o886675876613_0_1_f = o886675876613_0_clamp_false;
// #code: tones_step_5 (o885954456358)
vec3 o885954456358_0_false = clamp((o893705530016_0_3_rgba.rgb-vec3(p_o885954456358_value))/max(0.0001, p_o885954456358_width)+vec3(0.5), vec3(0.0), vec3(1.0));
vec3 o885954456358_0_true = vec3(1.0)-o885954456358_0_false;
// #output0: tones_step_5 (o885954456358)
vec4 o885954456358_0_1_rgba = vec4(o885954456358_0_false, o893705530016_0_3_rgba.a);
// #code: blend2_17 (o893755861661)
vec4 o893755861661_0_b = o885954456358_0_1_rgba;
vec4 o893755861661_0_l;
float o893755861661_0_a;
o893755861661_0_l = o893705530016_0_3_rgba;
o893755861661_0_a = p_o893755861661_amount1*o893822970521_0_1_f;
o893755861661_0_b = vec4(blend_overlay((uv), o893755861661_0_l.rgb, o893755861661_0_b.rgb, o893755861661_0_a*o893755861661_0_l.a), min(1.0, o893755861661_0_b.a+o893755861661_0_a*o893755861661_0_l.a));
// #output0: blend2_17 (o893755861661)
vec4 o893755861661_0_1_rgba = o893755861661_0_b;
// #code: pixelize_3 (o886440995610)
vec2 o886440995610_0_uv = floor(((uv)*vec2(p_o886440995610_x, p_o886440995610_y)))+vec2(0.5);
vec3 o886440995610_0_dither = fract(vec3(dot(vec2(171.0, 231.0), o886440995610_0_uv))/vec3(103.0, 71.0, 97.0));
// #output0: noise_anisotropic (o885937679140)
float o885937679140_0_3_f = anisotropic((fract(transform2((o886440995610_0_uv/vec2(p_o886440995610_x, p_o886440995610_y)), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), vec2(p_o885937679140_scale_x, p_o885937679140_scale_y), (seed_o885937679140+fract(_seed_variation_)), p_o885937679140_smoothness, p_o885937679140_interpolation);
// #output0: transform2_5 (o893705530016)
vec4 o893705530016_0_5_rgba = vec4(vec3(o885937679140_0_3_f), 1.0);
// #output0: pixelize_3 (o886440995610)
vec3 o886440995610_0_1_rgb = floor(((o893705530016_0_5_rgba).rgb)*p_o886440995610_c+p_o886440995610_d*(o886440995610_0_dither))/p_o886440995610_c;
// #code: math_7 (o884478061409)
float o884478061409_0_clamp_false = sin((elapsed_time)*p_o884478061409_default_in2);
float o884478061409_0_clamp_true = clamp(o884478061409_0_clamp_false, 0.0, 1.0);
// #output0: math_7 (o884478061409)
float o884478061409_0_1_f = o884478061409_0_clamp_true;
// #code: pixelize_2 (o884427729764)
vec2 o884427729764_0_uv = floor((((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0))*vec2(p_o884427729764_x, p_o884427729764_y)))+vec2(0.5);
vec3 o884427729764_0_dither = fract(vec3(dot(vec2(171.0, 231.0), o884427729764_0_uv))/vec3(103.0, 71.0, 97.0));
float o882649344910_0 = textureLod(texture_2, fract((o884427729764_0_uv/vec2(p_o884427729764_x, p_o884427729764_y))), 0.0).r;
// #output0: pixelize_2 (o884427729764)
vec3 o884427729764_0_1_rgb = floor(vec3(o882649344910_0)*p_o884427729764_c+p_o884427729764_d*(o884427729764_0_dither))/p_o884427729764_c;
// #code: remap (o882766785415)
float o882766785415_0_x = (dot(o884427729764_0_1_rgb, vec3(1.0))/3.0)*(p_o882766785415_max-p_o882766785415_min);
// #output0: remap (o882766785415)
float o882766785415_0_1_f = p_o882766785415_min+o882766785415_0_x-mod(o882766785415_0_x, max(p_o882766785415_step, 0.00000001));
// #code: pixelize (o884410952549)
vec2 o884410952549_0_uv = floor(((fract(transform2(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), vec2((elapsed_time / 3.0)*(2.0*o882766785415_0_1_f-1.0), p_o884377398119_translate_y*(2.0*1.0-1.0)), p_o884377398119_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o884377398119_scale_x*(2.0*1.0-1.0), p_o884377398119_scale_y*(2.0*1.0-1.0)))))*vec2(p_o884410952549_x, p_o884410952549_y)))+vec2(0.5);
vec3 o884410952549_0_dither = fract(vec3(dot(vec2(171.0, 231.0), o884410952549_0_uv))/vec3(103.0, 71.0, 97.0));
// #code: bricks3_3 (o883957967735)
vec4 o883957967735_0_rect = bricks_rb((o884410952549_0_uv/vec2(p_o884410952549_x, p_o884410952549_y)), vec2(p_o883957967735_columns, p_o883957967735_rows), p_o883957967735_repeat, p_o883957967735_row_offset);
vec4 o883957967735_0 = brick((o884410952549_0_uv/vec2(p_o884410952549_x, p_o884410952549_y)), o883957967735_0_rect.xy, o883957967735_0_rect.zw, p_o883957967735_mortar*1.0, p_o883957967735_round*1.0, max(0.001, p_o883957967735_bevel*1.0), 1.0 / p_o883957967735_rows);
// #output1: bricks3_3 (o883957967735)
vec4 o883957967735_1_1_fill = round(vec4(fract(o883957967735_0_rect.xy), o883957967735_0_rect.zw - o883957967735_0_rect.xy)*4096.0)/4096.0;
// #code: fill_to_random_grey_4 (o883974744950)
vec4 o883974744950_0_bb = o883957967735_1_1_fill;
// #output0: fill_to_random_grey_4 (o883974744950)
float o883974744950_0_1_f = mix(p_o883974744950_edgecolor, rand(vec2(float((seed_o883974744950+fract(_seed_variation_))), rand(vec2(rand(o883974744950_0_bb.xy), rand(o883974744950_0_bb.zw))))), step(0.0000001, dot(o883974744950_0_bb.zw, vec2(1.0))));
// #code: randomize (o884494838624)
vec3 o884494838624_0_rand = vec3(o883974744950_0_1_f);
// #output0: randomize (o884494838624)
vec3 o884494838624_0_1_rgb = rand3( vec2( float((seed_o884494838624+fract(_seed_variation_))) + o884494838624_0_rand.x, rand( o884494838624_0_rand.yz ) ) );
// #code: tones_step_3 (o884629056348)
vec3 o884629056348_0_false = clamp((vec4(o884494838624_0_1_rgb, 1.0).rgb-vec3(p_o884629056348_value))/max(0.0001, p_o884629056348_width)+vec3(0.5), vec3(0.0), vec3(1.0));
vec3 o884629056348_0_true = vec3(1.0)-o884629056348_0_false;
// #output0: tones_step_3 (o884629056348)
vec4 o884629056348_0_1_rgba = vec4(o884629056348_0_false, vec4(o884494838624_0_1_rgb, 1.0).a);
vec4 o884327066479_0 = textureLod(texture_3, fract((fract(transform2((o884410952549_0_uv/vec2(p_o884410952549_x, p_o884410952549_y)), vec2(p_o884612279131_translate_x*(2.0*1.0-1.0), p_o884612279131_translate_y*(2.0*1.0-1.0)), p_o884612279131_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o884612279131_scale_x*(2.0*(dot((o884629056348_0_1_rgba).rgb, vec3(1.0))/3.0)-1.0), p_o884612279131_scale_y*(2.0*1.0-1.0)))))), 0.0);
// #output0: transform2_3 (o884612279131)
vec4 o884612279131_0_1_rgba = o884327066479_0;
// #output0: pixelize (o884410952549)
vec3 o884410952549_0_1_rgb = floor(((o884612279131_0_1_rgba).rgb)*p_o884410952549_c+p_o884410952549_d*(o884410952549_0_dither))/p_o884410952549_c;
// #output0: transform2_2 (o884377398119)
vec4 o884377398119_0_1_rgba = vec4(o884410952549_0_1_rgb, 1.0);
// #code: math_13 (o884662610777)
float o884662610777_0_clamp_false = (dot(o884427729764_0_1_rgb, vec3(1.0))/3.0)*p_o884662610777_default_in2;
float o884662610777_0_clamp_true = clamp(o884662610777_0_clamp_false, 0.0, 1.0);
// #output0: math_13 (o884662610777)
float o884662610777_0_1_f = o884662610777_0_clamp_false;
// #code: math_12 (o884645833562)
float o884645833562_0_clamp_false = mod(o884662610777_0_1_f, p_o884645833562_default_in2);
float o884645833562_0_clamp_true = clamp(o884645833562_0_clamp_false, 0.0, 1.0);
// #output0: math_12 (o884645833562)
float o884645833562_0_1_f = o884645833562_0_clamp_false;
// #code: blend2_5 (o884461284194)
vec4 o884461284194_0_b = vec4(vec3(o884645833562_0_1_f), 1.0);
vec4 o884461284194_0_l;
float o884461284194_0_a;
o884461284194_0_l = o884377398119_0_1_rgba;
o884461284194_0_a = p_o884461284194_amount1*o884478061409_0_1_f;
o884461284194_0_b = vec4(blend_normal(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), o884461284194_0_l.rgb, o884461284194_0_b.rgb, o884461284194_0_a*o884461284194_0_l.a), min(1.0, o884461284194_0_b.a+o884461284194_0_a*o884461284194_0_l.a));
// #output0: blend2_5 (o884461284194)
vec4 o884461284194_0_1_rgba = o884461284194_0_b;
// #code: bricks3_2 (o882481572757)
vec4 o882481572757_0_rect = bricks_rb(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), vec2(p_o882481572757_columns, p_o882481572757_rows), p_o882481572757_repeat, p_o882481572757_row_offset);
vec4 o882481572757_0 = brick(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), o882481572757_0_rect.xy, o882481572757_0_rect.zw, p_o882481572757_mortar*1.0, p_o882481572757_round*1.0, max(0.001, p_o882481572757_bevel*1.0), 1.0 / p_o882481572757_rows);
// #output1: bricks3_2 (o882481572757)
vec4 o882481572757_1_1_fill = round(vec4(fract(o882481572757_0_rect.xy), o882481572757_0_rect.zw - o882481572757_0_rect.xy)*4096.0)/4096.0;
// #code: fill_to_position_3 (o882699676555)
vec2 o882699676555_0_c = fract(o882481572757_1_1_fill.xy+0.5*o882481572757_1_1_fill.zw);
// #output0: fill_to_position_3 (o882699676555)
float o882699676555_0_1_f = o882699676555_0_c.y;
// #code: math_8 (o882716453770)
float o882716453770_0_clamp_false = o882699676555_0_1_f*p_o882716453770_default_in2;
float o882716453770_0_clamp_true = clamp(o882716453770_0_clamp_false, 0.0, 1.0);
// #output0: math_8 (o882716453770)
float o882716453770_0_1_f = o882716453770_0_clamp_false;
// #code: math_9 (o882733230985)
float o882733230985_0_clamp_false = mod(o882716453770_0_1_f, p_o882733230985_default_in2);
float o882733230985_0_clamp_true = clamp(o882733230985_0_clamp_false, 0.0, 1.0);
// #output0: math_9 (o882733230985)
float o882733230985_0_1_f = o882733230985_0_clamp_true;
// #output0: colorize_3 (o893269322418)
vec4 o893269322418_0_1_rgba = o893269322418_gradient_gradient_fct(o882733230985_0_1_f);
// #output0: brightness_contrast (o893588089514)
vec4 o893588089514_0_1_rgba = vec4(clamp(o893269322418_0_1_rgba.rgb*p_o893588089514_contrast+vec3(p_o893588089514_brightness)+0.5-p_o893588089514_contrast*0.5, vec3(0.0), vec3(1.0)), o893269322418_0_1_rgba.a);
// #code: math_10 (o882750008200)
float o882750008200_0_clamp_false = (1.0-step(o882733230985_0_1_f,p_o882750008200_default_in1));
float o882750008200_0_clamp_true = clamp(o882750008200_0_clamp_false, 0.0, 1.0);
// #output0: math_10 (o882750008200)
float o882750008200_0_1_f = o882750008200_0_clamp_false;
// #code: remap_2 (o883907636090)
float o883907636090_0_x = o882750008200_0_1_f*(p_o883907636090_max-p_o883907636090_min);
// #output0: remap_2 (o883907636090)
float o883907636090_0_1_f = p_o883907636090_min+o883907636090_0_x-mod(o883907636090_0_x, max(p_o883907636090_step, 0.00000001));
vec4 o882599013264_0 = textureLod(texture_4, fract((fract(transform2(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), vec2((elapsed_time / 3.0)*(2.0*o882766785415_0_1_f-1.0), p_o882515127187_translate_y*(2.0*1.0-1.0)), p_o882515127187_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o882515127187_scale_x*(2.0*1.0-1.0), p_o882515127187_scale_y*(2.0*1.0-1.0)))))), 0.0);
// #output0: transform2 (o882515127187)
vec4 o882515127187_0_1_rgba = o882599013264_0;
// #code: blend2_4 (o884394175334)
vec4 o884394175334_0_b = o882515127187_0_1_rgba;
vec4 o884394175334_0_l;
float o884394175334_0_a;
o884394175334_0_l = o884377398119_0_1_rgba;
o884394175334_0_a = p_o884394175334_amount1*1.0;
o884394175334_0_b = vec4(blend_screen(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), o884394175334_0_l.rgb, o884394175334_0_b.rgb, o884394175334_0_a*o884394175334_0_l.a), min(1.0, o884394175334_0_b.a+o884394175334_0_a*o884394175334_0_l.a));
// #output0: blend2_4 (o884394175334)
vec4 o884394175334_0_1_rgba = o884394175334_0_b;
// #output0: sharpen_3 (o893604866728)
vec3 o893604866728_0_1_rgb = o893604866728_fct(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), _seed_variation_, _controlled_variation_);
// #code: blend2_2 (o883941190521)
vec4 o883941190521_0_b = vec4(o893604866728_0_1_rgb, 1.0);
vec4 o883941190521_0_l;
float o883941190521_0_a;
o883941190521_0_l = o884394175334_0_1_rgba;
o883941190521_0_a = p_o883941190521_amount1*o883907636090_0_1_f;
o883941190521_0_b = vec4(blend_normal(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), o883941190521_0_l.rgb, o883941190521_0_b.rgb, o883941190521_0_a*o883941190521_0_l.a), min(1.0, o883941190521_0_b.a+o883941190521_0_a*o883941190521_0_l.a));
o883941190521_0_l = o893588089514_0_1_rgba;
o883941190521_0_a = p_o883941190521_amount2*1.0;
o883941190521_0_b = vec4(blend_burn(((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0)))))+p_o893722307231_amount*((transform2_clamp(transform2((uv), vec2(p_o885786684200_translate_x*(2.0*1.0-1.0), p_o885786684200_translate_y*(2.0*1.0-1.0)), p_o885786684200_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o885786684200_scale_x*(2.0*1.0-1.0), p_o885786684200_scale_y*(2.0*1.0-1.0))))).yx-vec2(p_o893722307231_center))*vec2(1.0, 0.0)), o883941190521_0_l.rgb, o883941190521_0_b.rgb, o883941190521_0_a*o883941190521_0_l.a), min(1.0, o883941190521_0_b.a+o883941190521_0_a*o883941190521_0_l.a));
// #output0: blend2_2 (o883941190521)
vec4 o883941190521_0_1_rgba = o883941190521_0_b;
// #code: adjust_hsv_2 (o893671975585)
vec4 o893671975585_0_rbga = o883941190521_0_1_rgba;
vec3 o893671975585_0_hsv = rgb_to_hsv(o893671975585_0_rbga.rgb);
o893671975585_0_hsv.x += p_o893671975585_hue;
o893671975585_0_hsv.y = clamp(o893671975585_0_hsv.y*p_o893671975585_saturation, 0.0, 1.0);
o893671975585_0_hsv.z = clamp(o893671975585_0_hsv.z*p_o893671975585_value, 0.0, 1.0);
// #output0: adjust_hsv_2 (o893671975585)
vec4 o893671975585_0_1_rgba = vec4(hsv_to_rgb(o893671975585_0_hsv), o893671975585_0_rbga.a);
// #code: alter_hsv (o884511615839)
vec4 o884511615839_0_rbga = o893671975585_0_1_rgba;
vec3 o884511615839_0_hsv = rgb_to_hsv(o884511615839_0_rbga.rgb);
o884511615839_0_hsv.x = fract(o884511615839_0_hsv.x+p_o884511615839_hue*p_o884511615839_all*((dot((o884461284194_0_1_rgba).rgb, vec3(1.0))/3.0)-0.5));
o884511615839_0_hsv.y = clamp(o884511615839_0_hsv.y+p_o884511615839_saturation*p_o884511615839_all*(0.5-0.5), 0.0, 1.0);
o884511615839_0_hsv.z = clamp(o884511615839_0_hsv.z+p_o884511615839_value*p_o884511615839_all*(0.5-0.5), 0.0, 1.0);
// #output0: alter_hsv (o884511615839)
vec4 o884511615839_0_1_rgba = vec4(hsv_to_rgb(o884511615839_0_hsv), o884511615839_0_rbga.a);
// #output0: shear (o893722307231)
vec4 o893722307231_0_1_rgba = o884511615839_0_1_rgba;
// #output0: transform2_4 (o885786684200)
vec4 o885786684200_0_1_rgba = o893722307231_0_1_rgba;
// #code: blend2_14 (o886424218396)
vec4 o886424218396_0_b = o885786684200_0_1_rgba;
vec4 o886424218396_0_l;
float o886424218396_0_a;
o886424218396_0_l = vec4(o886440995610_0_1_rgb, 1.0);
o886424218396_0_a = p_o886424218396_amount1*(dot((o893755861661_0_1_rgba).rgb, vec3(1.0))/3.0);
o886424218396_0_b = vec4(blend_multiply((uv), o886424218396_0_l.rgb, o886424218396_0_b.rgb, o886424218396_0_a*o886424218396_0_l.a), min(1.0, o886424218396_0_b.a+o886424218396_0_a*o886424218396_0_l.a));
o886424218396_0_l = vec4(vec3(o886675876613_0_1_f), 1.0);
o886424218396_0_a = p_o886424218396_amount2*1.0;
o886424218396_0_b = vec4(blend_exclusion((uv), o886424218396_0_l.rgb, o886424218396_0_b.rgb, o886424218396_0_a*o886424218396_0_l.a), min(1.0, o886424218396_0_b.a+o886424218396_0_a*o886424218396_0_l.a));
o886424218396_0_l = vec4(vec3(o893906856596_0_1_f), 1.0);
o886424218396_0_a = p_o886424218396_amount3*1.0;
o886424218396_0_b = vec4(blend_difference((uv), o886424218396_0_l.rgb, o886424218396_0_b.rgb, o886424218396_0_a*o886424218396_0_l.a), min(1.0, o886424218396_0_b.a+o886424218396_0_a*o886424218396_0_l.a));
// #output0: blend2_14 (o886424218396)
vec4 o886424218396_0_1_rgba = o886424218396_0_b;
// #output2: graph_5/decompose (o897295854191)
float o897295854191_2_1_f = o886424218396_0_1_rgba.b;
// #code: graph_5/graph_4/math_5 (o896289221236)
float o896289221236_0_clamp_false = max(o897295854191_2_1_f,(dot((o896222112377_0_1_rgba).rgb, vec3(1.0))/3.0));
float o896289221236_0_clamp_true = clamp(o896289221236_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_4/math_5 (o896289221236)
float o896289221236_0_1_f = o896289221236_0_clamp_false;
// #code: graph_5/graph_4/math_8 (o896305998451)
float o896305998451_0_clamp_false = min(o896289221236_0_1_f,(dot((o896205335160_0_1_rgba).rgb, vec3(1.0))/3.0));
float o896305998451_0_clamp_true = clamp(o896305998451_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_4/math_8 (o896305998451)
float o896305998451_0_1_f = o896305998451_0_clamp_false;
// #output0: graph_5/graph_3/uniform_greyscale_3 (o895165147776)
float o895165147776_0_1_f = p_o895165147776_color;
// #output0: graph_5/graph_3/uniform_greyscale_4 (o895148370561)
float o895148370561_0_1_f = p_o895148370561_color;
// #code: graph_5/graph_3/math (o895131593346)
float o895131593346_0_clamp_false = (1.0-step(o895148370561_0_1_f,o895165147776_0_1_f));
float o895131593346_0_clamp_true = clamp(o895131593346_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_3/math (o895131593346)
float o895131593346_0_1_f = o895131593346_0_clamp_false;
// #code: graph_5/graph_3/blend_2 (o895098038915)
vec4 o895098038915_0_s1 = vec4(vec3(o895148370561_0_1_f), 1.0);
vec4 o895098038915_0_s2 = vec4(vec3(o895165147776_0_1_f), 1.0);
float o895098038915_0_a = p_o895098038915_amount*o895131593346_0_1_f;
// #output0: graph_5/graph_3/blend_2 (o895098038915)
vec4 o895098038915_0_1_rgba = vec4(blend_normal((uv), o895098038915_0_s1.rgb, o895098038915_0_s2.rgb, o895098038915_0_a*o895098038915_0_s1.a), min(1.0, o895098038915_0_s2.a+o895098038915_0_a*o895098038915_0_s1.a));
// #code: graph_5/graph_3/blend (o895114816132)
vec4 o895114816132_0_s1 = vec4(vec3(o895165147776_0_1_f), 1.0);
vec4 o895114816132_0_s2 = vec4(vec3(o895148370561_0_1_f), 1.0);
float o895114816132_0_a = p_o895114816132_amount*o895131593346_0_1_f;
// #output0: graph_5/graph_3/blend (o895114816132)
vec4 o895114816132_0_1_rgba = vec4(blend_normal((uv), o895114816132_0_s1.rgb, o895114816132_0_s2.rgb, o895114816132_0_a*o895114816132_0_s1.a), min(1.0, o895114816132_0_s2.a+o895114816132_0_a*o895114816132_0_s1.a));
// #output1: graph_5/decompose (o897295854191)
float o897295854191_1_2_f = o886424218396_0_1_rgba.g;
// #code: graph_5/graph_3/math_5 (o895181924991)
float o895181924991_0_clamp_false = max(o897295854191_1_2_f,(dot((o895114816132_0_1_rgba).rgb, vec3(1.0))/3.0));
float o895181924991_0_clamp_true = clamp(o895181924991_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_3/math_5 (o895181924991)
float o895181924991_0_1_f = o895181924991_0_clamp_false;
// #code: graph_5/graph_3/math_8 (o895198702206)
float o895198702206_0_clamp_false = min(o895181924991_0_1_f,(dot((o895098038915_0_1_rgba).rgb, vec3(1.0))/3.0));
float o895198702206_0_clamp_true = clamp(o895198702206_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_3/math_8 (o895198702206)
float o895198702206_0_1_f = o895198702206_0_clamp_false;
// #output0: graph_5/graph_2/uniform_greyscale_3 (o894057851531)
float o894057851531_0_1_f = p_o894057851531_color;
// #output0: graph_5/graph_2/uniform_greyscale_4 (o894041074316)
float o894041074316_0_1_f = p_o894041074316_color;
// #code: graph_5/graph_2/math (o894024297101)
float o894024297101_0_clamp_false = (1.0-step(o894041074316_0_1_f,o894057851531_0_1_f));
float o894024297101_0_clamp_true = clamp(o894024297101_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_2/math (o894024297101)
float o894024297101_0_1_f = o894024297101_0_clamp_false;
// #code: graph_5/graph_2/blend_2 (o893990742671)
vec4 o893990742671_0_s1 = vec4(vec3(o894041074316_0_1_f), 1.0);
vec4 o893990742671_0_s2 = vec4(vec3(o894057851531_0_1_f), 1.0);
float o893990742671_0_a = p_o893990742671_amount*o894024297101_0_1_f;
// #output0: graph_5/graph_2/blend_2 (o893990742671)
vec4 o893990742671_0_1_rgba = vec4(blend_normal((uv), o893990742671_0_s1.rgb, o893990742671_0_s2.rgb, o893990742671_0_a*o893990742671_0_s1.a), min(1.0, o893990742671_0_s2.a+o893990742671_0_a*o893990742671_0_s1.a));
// #code: graph_5/graph_2/blend (o894007519886)
vec4 o894007519886_0_s1 = vec4(vec3(o894057851531_0_1_f), 1.0);
vec4 o894007519886_0_s2 = vec4(vec3(o894041074316_0_1_f), 1.0);
float o894007519886_0_a = p_o894007519886_amount*o894024297101_0_1_f;
// #output0: graph_5/graph_2/blend (o894007519886)
vec4 o894007519886_0_1_rgba = vec4(blend_normal((uv), o894007519886_0_s1.rgb, o894007519886_0_s2.rgb, o894007519886_0_a*o894007519886_0_s1.a), min(1.0, o894007519886_0_s2.a+o894007519886_0_a*o894007519886_0_s1.a));
// #output0: graph_5/decompose (o897295854191)
float o897295854191_0_3_f = o886424218396_0_1_rgba.r;
// #code: graph_5/graph_2/math_5 (o894074628746)
float o894074628746_0_clamp_false = max(o897295854191_0_3_f,(dot((o894007519886_0_1_rgba).rgb, vec3(1.0))/3.0));
float o894074628746_0_clamp_true = clamp(o894074628746_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_2/math_5 (o894074628746)
float o894074628746_0_1_f = o894074628746_0_clamp_false;
// #code: graph_5/graph_2/math_8 (o894091405961)
float o894091405961_0_clamp_false = min(o894074628746_0_1_f,(dot((o893990742671_0_1_rgba).rgb, vec3(1.0))/3.0));
float o894091405961_0_clamp_true = clamp(o894091405961_0_clamp_false, 0.0, 1.0);
// #output0: graph_5/graph_2/math_8 (o894091405961)
float o894091405961_0_1_f = o894091405961_0_clamp_false;
// #output0: graph_5/combine_2 (o897312631405)
vec4 o897312631405_0_1_rgba = vec4(o894091405961_0_1_f, o895198702206_0_1_f, o896305998451_0_1_f, 1.0);
return o897312631405_0_1_rgba;
}
float o885870570277_input_d(vec2 uv, float _seed_variation_, vec4 _controlled_variation_) {
// #code: pixelize_3 (o886440995610)
vec2 o886440995610_0_uv = floor((uv*vec2(p_o886440995610_x, p_o886440995610_y)))+vec2(0.5);
vec3 o886440995610_0_dither = fract(vec3(dot(vec2(171.0, 231.0), o886440995610_0_uv))/vec3(103.0, 71.0, 97.0));
// #output0: noise_anisotropic (o885937679140)
float o885937679140_0_1_f = anisotropic((fract(transform2((o886440995610_0_uv/vec2(p_o886440995610_x, p_o886440995610_y)), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), vec2(p_o885937679140_scale_x, p_o885937679140_scale_y), (seed_o885937679140+fract(_seed_variation_)), p_o885937679140_smoothness, p_o885937679140_interpolation);
// #output0: transform2_5 (o893705530016)
vec4 o893705530016_0_1_rgba = vec4(vec3(o885937679140_0_1_f), 1.0);
// #output0: pixelize_3 (o886440995610)
vec3 o886440995610_0_1_rgb = floor(((o893705530016_0_1_rgba).rgb)*p_o886440995610_c+p_o886440995610_d*(o886440995610_0_dither))/p_o886440995610_c;
return (dot(o886440995610_0_1_rgb, vec3(1.0))/3.0);
}
// #instance: warp (o885870570277)
vec2 o885870570277_slope(vec2 uv, float epsilon, float _seed_variation_, vec4 _controlled_variation_) {
	return vec2(o885870570277_input_d((fract(uv+vec2(epsilon, 0.0))), _seed_variation_, _controlled_variation_)-o885870570277_input_d((fract(uv-vec2(epsilon, 0.0))), _seed_variation_, _controlled_variation_), o885870570277_input_d((fract(uv+vec2(0.0, epsilon))), _seed_variation_, _controlled_variation_)-o885870570277_input_d((fract(uv-vec2(0.0, epsilon))), _seed_variation_, _controlled_variation_));
}
vec3 o885988010786_input_palette(vec2 uv, float _seed_variation_, vec4 _controlled_variation_) {
// #output0: translate (o885769906985)
vec4 o885769906985_0_1_rgba = vec4((uv-vec2(p_o885769906985_translate_x, p_o885769906985_translate_y)), 0.0, 1.0);
return ((o885769906985_0_1_rgba).rgb);
}
// #instance: palettize (o885988010786)
vec3 find_color_from_palette_o885988010786(vec3 color, int size, float _seed_variation_, vec4 _controlled_variation_) {
	float min_dist = 10.0;
	vec3 best_color = vec3(0.0);
	for (int i = 0; i < size; ++i) {
		float x = (float(i)+0.5)/float(size);
		for (int j = 0; j < size; ++j) {
			float y = (float(j)+0.5)/float(size);
			vec3 c = o885988010786_input_palette((vec2(x, y)), _seed_variation_, _controlled_variation_);
			float l = length(color - c);
			if (l < min_dist) {
				min_dist = l;
				best_color = c;
			}
		}
	}
	return best_color;
}
vec4 o885233036099_input_in(vec2 uv, float _seed_variation_, vec4 _controlled_variation_) {
// #code: bricks3_4 (o893923633811)
vec4 o893923633811_0_rect = bricks_rb((fract(transform2((uv), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), vec2(p_o893923633811_columns, p_o893923633811_rows), p_o893923633811_repeat, p_o893923633811_row_offset);
vec4 o893923633811_0 = brick((fract(transform2((uv), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), o893923633811_0_rect.xy, o893923633811_0_rect.zw, p_o893923633811_mortar*1.0, p_o893923633811_round*1.0, max(0.001, p_o893923633811_bevel*1.0), 1.0 / p_o893923633811_rows);
// #output1: bricks3_4 (o893923633811)
vec4 o893923633811_1_1_fill = round(vec4(fract(o893923633811_0_rect.xy), o893923633811_0_rect.zw - o893923633811_0_rect.xy)*4096.0)/4096.0;
// #code: fill_to_random_grey_5 (o893940411026)
vec4 o893940411026_0_bb = o893923633811_1_1_fill;
// #output0: fill_to_random_grey_5 (o893940411026)
float o893940411026_0_1_f = mix(p_o893940411026_edgecolor, rand(vec2(float((seed_o893940411026+fract(_seed_variation_))), rand(vec2(rand(o893940411026_0_bb.xy), rand(o893940411026_0_bb.zw))))), step(0.0000001, dot(o893940411026_0_bb.zw, vec2(1.0))));
// #output2: transform2_5 (o893705530016)
vec4 o893705530016_2_1_rgba = vec4(vec3(o893940411026_0_1_f), 1.0);
// #code: tones_range_8 (o893873302166)
float o893873302166_0_step = clamp(((dot((o893705530016_2_1_rgba).rgb, vec3(1.0))/3.0) - (p_o893873302166_value))/max(0.0001, p_o893873302166_width)+0.5, 0.0, 1.0);
float o893873302166_0_false = clamp((min(o893873302166_0_step, 1.0-o893873302166_0_step) * 2.0) / (1.0 - p_o893873302166_contrast), 0.0, 1.0);
float o893873302166_0_true = 1.0-o893873302166_0_false;
// #output0: tones_range_8 (o893873302166)
float o893873302166_0_1_f = o893873302166_0_false;
// #output0: uniform_7 (o893890079381)
vec4 o893890079381_0_1_rgba = p_o893890079381_color;
// #code: tones_range_7 (o893822970521)
float o893822970521_0_step = clamp(((dot((o893705530016_2_1_rgba).rgb, vec3(1.0))/3.0) - (p_o893822970521_value))/max(0.0001, p_o893822970521_width)+0.5, 0.0, 1.0);
float o893822970521_0_false = clamp((min(o893822970521_0_step, 1.0-o893822970521_0_step) * 2.0) / (1.0 - p_o893822970521_contrast), 0.0, 1.0);
float o893822970521_0_true = 1.0-o893822970521_0_false;
// #output0: tones_range_7 (o893822970521)
float o893822970521_0_1_f = o893822970521_0_false;
// #output0: noise_anisotropic_2 (o886642322183)
float o886642322183_0_1_f = anisotropic((fract(transform2((uv), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), vec2(p_o886642322183_scale_x, p_o886642322183_scale_y), (seed_o886642322183+fract(_seed_variation_)), p_o886642322183_smoothness, p_o886642322183_interpolation);
// #output1: transform2_5 (o893705530016)
vec4 o893705530016_1_2_rgba = vec4(vec3(o886642322183_0_1_f), 1.0);
// #output0: uniform_greyscale_3 (o886457772827)
float o886457772827_0_1_f = (elapsed_time / 80.0);
// #code: math_21 (o886625544968)
float o886625544968_0_clamp_false = o886457772827_0_1_f+(dot((o893705530016_1_2_rgba).rgb, vec3(1.0))/3.0);
float o886625544968_0_clamp_true = clamp(o886625544968_0_clamp_false, 0.0, 1.0);
// #output0: math_21 (o886625544968)
float o886625544968_0_1_f = o886625544968_0_clamp_false;
// #code: math_25 (o893839747736)
float o893839747736_0_clamp_false = o886625544968_0_1_f*o893822970521_0_1_f;
float o893839747736_0_clamp_true = clamp(o893839747736_0_clamp_false, 0.0, 1.0);
// #output0: math_25 (o893839747736)
float o893839747736_0_1_f = o893839747736_0_clamp_false;
// #code: math_18 (o886541658893)
float o886541658893_0_clamp_false = o893839747736_0_1_f+p_o886541658893_default_in2;
float o886541658893_0_clamp_true = clamp(o886541658893_0_clamp_false, 0.0, 1.0);
// #output0: math_18 (o886541658893)
float o886541658893_0_1_f = o886541658893_0_clamp_false;
// #code: math_17 (o886524881678)
float o886524881678_0_clamp_false = sin(o886541658893_0_1_f*p_o886524881678_default_in2);
float o886524881678_0_clamp_true = clamp(o886524881678_0_clamp_false, 0.0, 1.0);
// #output0: math_17 (o886524881678)
float o886524881678_0_1_f = o886524881678_0_clamp_false;
// #code: math_19 (o886558436108)
float o886558436108_0_clamp_false = o893839747736_0_1_f+p_o886558436108_default_in2;
float o886558436108_0_clamp_true = clamp(o886558436108_0_clamp_false, 0.0, 1.0);
// #output0: math_19 (o886558436108)
float o886558436108_0_1_f = o886558436108_0_clamp_false;
// #code: math_15 (o886491327248)
float o886491327248_0_clamp_false = sin(o886558436108_0_1_f*p_o886491327248_default_in2);
float o886491327248_0_clamp_true = clamp(o886491327248_0_clamp_false, 0.0, 1.0);
// #output0: math_15 (o886491327248)
float o886491327248_0_1_f = o886491327248_0_clamp_false;
// #code: math_14 (o886474550033)
float o886474550033_0_clamp_false = sin(o893839747736_0_1_f*p_o886474550033_default_in2);
float o886474550033_0_clamp_true = clamp(o886474550033_0_clamp_false, 0.0, 1.0);
// #output0: math_14 (o886474550033)
float o886474550033_0_1_f = o886474550033_0_clamp_false;
// #code: math_16 (o886508104463)
float o886508104463_0_clamp_false = o886474550033_0_1_f/o886491327248_0_1_f;
float o886508104463_0_clamp_true = clamp(o886508104463_0_clamp_false, 0.0, 1.0);
// #output0: math_16 (o886508104463)
float o886508104463_0_1_f = o886508104463_0_clamp_true;
// #code: math_20 (o886575213323)
float o886575213323_0_clamp_false = o886508104463_0_1_f+o886524881678_0_1_f;
float o886575213323_0_clamp_true = clamp(o886575213323_0_clamp_false, 0.0, 1.0);
// #output0: math_20 (o886575213323)
float o886575213323_0_1_f = o886575213323_0_clamp_true;
// #code: tones_range_6 (o886709431043)
float o886709431043_0_step = clamp((o886575213323_0_1_f - (p_o886709431043_value))/max(0.0001, p_o886709431043_width)+0.5, 0.0, 1.0);
float o886709431043_0_false = clamp((min(o886709431043_0_step, 1.0-o886709431043_0_step) * 2.0) / (1.0 - p_o886709431043_contrast), 0.0, 1.0);
float o886709431043_0_true = 1.0-o886709431043_0_false;
// #output0: tones_range_6 (o886709431043)
float o886709431043_0_1_f = o886709431043_0_false;
// #output0: noise_anisotropic (o885937679140)
float o885937679140_0_1_f = anisotropic((fract(transform2((uv), vec2(p_o893705530016_translate_x*(2.0*1.0-1.0), p_o893705530016_translate_y*(2.0*1.0-1.0)), p_o893705530016_rotate*0.01745329251*(2.0*1.0-1.0), vec2(p_o893705530016_scale_x*(2.0*1.0-1.0), p_o893705530016_scale_y*(2.0*1.0-1.0))))), vec2(p_o885937679140_scale_x, p_o885937679140_scale_y), (seed_o885937679140+fract(_seed_variation_)), p_o885937679140_smoothness, p_o885937679140_interpolation);
// #output0: transform2_5 (o893705530016)
vec4 o893705530016_0_3_rgba = vec4(vec3(o885937679140_0_1_f), 1.0);
// #code: tones_step_5 (o885954456358)
vec3 o885954456358_0_false = clamp((o893705530016_0_3_rgba.rgb-vec3(p_o885954456358_value))/max(0.0001, p_o885954456358_width)+vec3(0.5), vec3(0.0), vec3(1.0));
vec3 o885954456358_0_true = vec3(1.0)-o885954456358_0_false;
// #output0: tones_step_5 (o885954456358)
vec4 o885954456358_0_1_rgba = vec4(o885954456358_0_false, o893705530016_0_3_rgba.a);
// #code: blend2_17 (o893755861661)
vec4 o893755861661_0_b = o885954456358_0_1_rgba;
vec4 o893755861661_0_l;
float o893755861661_0_a;
o893755861661_0_l = o893705530016_0_3_rgba;
o893755861661_0_a = p_o893755861661_amount1*o893822970521_0_1_f;
o893755861661_0_b = vec4(blend_overlay((uv), o893755861661_0_l.rgb, o893755861661_0_b.rgb, o893755861661_0_a*o893755861661_0_l.a), min(1.0, o893755861661_0_b.a+o893755861661_0_a*o893755861661_0_l.a));
// #output0: blend2_17 (o893755861661)
vec4 o893755861661_0_1_rgba = o893755861661_0_b;
// #code: warp (o885870570277)
vec2 o885870570277_0_slope = o885870570277_slope((uv), p_o885870570277_eps, _seed_variation_, _controlled_variation_);
vec2 o885870570277_0_warp = o885870570277_0_slope;
// #code: palettize (o885988010786)
// #output0: translate (o885769906985)
vec4 o885769906985_0_1_rgba = vec4((((uv)+p_o885870570277_amount*1.0*o885870570277_0_warp)-vec2(p_o885769906985_translate_x, p_o885769906985_translate_y)), 0.0, 1.0);
// #output0: palettize (o885988010786)
vec3 o885988010786_0_1_rgb = find_color_from_palette_o885988010786(((o885769906985_0_1_rgba).rgb), int(min(p_o885988010786_size, 32.0)), _seed_variation_, _controlled_variation_);
// #output0: warp (o885870570277)
vec4 o885870570277_0_1_rgba = vec4(o885988010786_0_1_rgb, 1.0);
// #output0: translate (o885769906985)
vec4 o885769906985_0_3_rgba = vec4(((uv)-vec2(p_o885769906985_translate_x, p_o885769906985_translate_y)), 0.0, 1.0);
// #code: blend2_13 (o885971233571)
vec4 o885971233571_0_b = o885769906985_0_3_rgba;
vec4 o885971233571_0_l;
float o885971233571_0_a;
o885971233571_0_l = o885870570277_0_1_rgba;
o885971233571_0_a = p_o885971233571_amount1*(dot((o893755861661_0_1_rgba).rgb, vec3(1.0))/3.0);
o885971233571_0_b = vec4(blend_normal((uv), o885971233571_0_l.rgb, o885971233571_0_b.rgb, o885971233571_0_a*o885971233571_0_l.a), min(1.0, o885971233571_0_b.a+o885971233571_0_a*o885971233571_0_l.a));
o885971233571_0_l = vec4(vec3(o886709431043_0_1_f), 1.0);
o885971233571_0_a = p_o885971233571_amount2*1.0;
o885971233571_0_b = vec4(blend_screen((uv), o885971233571_0_l.rgb, o885971233571_0_b.rgb, o885971233571_0_a*o885971233571_0_l.a), min(1.0, o885971233571_0_b.a+o885971233571_0_a*o885971233571_0_l.a));
o885971233571_0_l = o893890079381_0_1_rgba;
o885971233571_0_a = p_o885971233571_amount3*o893873302166_0_1_f;
o885971233571_0_b = vec4(blend_dissolve((uv), o885971233571_0_l.rgb, o885971233571_0_b.rgb, o885971233571_0_a*o885971233571_0_l.a), min(1.0, o885971233571_0_b.a+o885971233571_0_a*o885971233571_0_l.a));
// #output0: blend2_13 (o885971233571)
vec4 o885971233571_0_1_rgba = o885971233571_0_b;
// #code: custom_uv_2 (o886055119648)
vec3 o886055119648_0_map = ((o885971233571_0_1_rgba).rgb);
float o886055119648_0_rnd =  float((seed_o886055119648+fract(_seed_variation_)))+o886055119648_0_map.z;
// #output0: custom_uv_2 (o886055119648)
vec4 o886055119648_0_1_rgba = o886055119648_input_in(get_from_tileset(1.0, o886055119648_0_rnd, old_custom_uv_transform(o886055119648_0_map.xy, vec2(p_o886055119648_sx, p_o886055119648_sy), p_o886055119648_rotate*0.01745329251, p_o886055119648_scale, vec2(o886055119648_0_map.z, float((seed_o886055119648+fract(_seed_variation_)))))), false ? o886055119648_0_rnd : 0.0, _controlled_variation_);
return o886055119648_0_1_rgba;
}
void fragment() {
	float _seed_variation_ = variation;
	vec4 _controlled_variation_ = vec4(0.0);
	vec2 uv = fract(UV);
vec4 o885585357617_0 = textureLod(texture_1, fract((scale((uv), vec2(0.5+p_o885283367744_cx, 0.5+p_o885283367744_cy), vec2((1.0 / 26.0), (1.0 / 26.0))))), 0.0);

// #code: tones_step_4 (o885753129770)
vec3 o885753129770_0_false = clamp((o885585357617_0.rgb-vec3(p_o885753129770_value))/max(0.0001, p_o885753129770_width)+vec3(0.5), vec3(0.0), vec3(1.0));
vec3 o885753129770_0_true = vec3(1.0)-o885753129770_0_false;
// #output0: tones_step_4 (o885753129770)
vec4 o885753129770_0_1_rgba = vec4(o885753129770_0_false, o885585357617_0.a);

// #output0: scale (o885283367744)
vec4 o885283367744_0_1_rgba = o885753129770_0_1_rgba;

// #output0: uniform_greyscale_2 (o885333699389)
float o885333699389_0_1_f = p_o885333699389_color;
vec4 o885702798124_0 = textureLod(texture_5, fract((uv)), 0.0);

// #code: custom_uv (o885233036099)
vec3 o885233036099_0_map = ((o885702798124_0).rgb);
float o885233036099_0_rnd =  float((seed_o885233036099+fract(_seed_variation_)))+o885233036099_0_map.z;
// #output0: custom_uv (o885233036099)
vec4 o885233036099_0_1_rgba = o885233036099_input_in(get_from_tileset(1.0, o885233036099_0_rnd, old_custom_uv_transform(o885233036099_0_map.xy, vec2(p_o885233036099_sx, p_o885233036099_sy), p_o885233036099_rotate*0.01745329251, p_o885233036099_scale, vec2(o885233036099_0_map.z, float((seed_o885233036099+fract(_seed_variation_)))))), false ? o885233036099_0_rnd : 0.0, _controlled_variation_);

// #code: blend2_12 (o885316922174)
vec4 o885316922174_0_b = o885233036099_0_1_rgba;
vec4 o885316922174_0_l;
float o885316922174_0_a;

o885316922174_0_l = vec4(vec3(o885333699389_0_1_f), 1.0);
o885316922174_0_a = p_o885316922174_amount1*1.0;
o885316922174_0_b = vec4(blend_multiply((uv), o885316922174_0_l.rgb, o885316922174_0_b.rgb, o885316922174_0_a*o885316922174_0_l.a), min(1.0, o885316922174_0_b.a+o885316922174_0_a*o885316922174_0_l.a));
// #output0: blend2_12 (o885316922174)
vec4 o885316922174_0_1_rgba = o885316922174_0_b;

// #code: adjust_hsv (o885568580402)
vec4 o885568580402_0_rbga = o885316922174_0_1_rgba;
vec3 o885568580402_0_hsv = rgb_to_hsv(o885568580402_0_rbga.rgb);
o885568580402_0_hsv.x += p_o885568580402_hue;
o885568580402_0_hsv.y = clamp(o885568580402_0_hsv.y*p_o885568580402_saturation, 0.0, 1.0);
o885568580402_0_hsv.z = clamp(o885568580402_0_hsv.z*p_o885568580402_value, 0.0, 1.0);
// #output0: adjust_hsv (o885568580402)
vec4 o885568580402_0_1_rgba = vec4(hsv_to_rgb(o885568580402_0_hsv), o885568580402_0_rbga.a);

// #code: blend2_11 (o885300144959)
vec4 o885300144959_0_b = o885568580402_0_1_rgba;
vec4 o885300144959_0_l;
float o885300144959_0_a;

o885300144959_0_l = o885283367744_0_1_rgba;
o885300144959_0_a = p_o885300144959_amount1*1.0;
o885300144959_0_b = vec4(blend_multiply((uv), o885300144959_0_l.rgb, o885300144959_0_b.rgb, o885300144959_0_a*o885300144959_0_l.a), min(1.0, o885300144959_0_b.a+o885300144959_0_a*o885300144959_0_l.a));
// #output0: blend2_11 (o885300144959)
vec4 o885300144959_0_1_rgba = o885300144959_0_b;

// #code: adjust_hsv_3 (o899258788452)
vec4 o899258788452_0_rbga = o885300144959_0_1_rgba;
vec3 o899258788452_0_hsv = rgb_to_hsv(o899258788452_0_rbga.rgb);
o899258788452_0_hsv.x += p_o899258788452_hue;
o899258788452_0_hsv.y = clamp(o899258788452_0_hsv.y*p_o899258788452_saturation, 0.0, 1.0);
o899258788452_0_hsv.z = clamp(o899258788452_0_hsv.z*p_o899258788452_value, 0.0, 1.0);
// #output0: adjust_hsv_3 (o899258788452)
vec4 o899258788452_0_1_rgba = vec4(hsv_to_rgb(o899258788452_0_hsv), o899258788452_0_rbga.a);

	vec4 color_tex = o899258788452_0_1_rgba;
	color_tex = mix(pow((color_tex + vec4(0.055)) * (1.0 / (1.0 + 0.055)),vec4(2.4)),color_tex * (1.0 / 12.92),lessThan(color_tex,vec4(0.04045)));
	COLOR = color_tex;
}
