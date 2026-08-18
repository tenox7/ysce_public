#include "YS_GLSL_HEADER.glsl"

varying  LOWP  vec4 colorOut;

#include "YS_GLSL_TEXTURE_VARIABLE.glsl"
#ifndef YSGLSL_OPAQUE
	#include "YS_GLSL_ALPHA_CUTOFF_PARAMETER.glsl"
#endif
uniform  MIDP  float fogEnabled;
uniform  MIDP  float fogDensity;
uniform  LOWP  vec4  fogColor;
#ifdef YSGLSL_VERTEX_FOG
	varying  MIDP float fogFactor;
#else
	varying  HIGHP float fogZ;
#endif

void main()
{
	gl_FragColor=colorOut;

	#include "YS_GLSL_TEXTURE_IN_FRAGMENTSHADER.glsl"
#ifndef YSGLSL_OPAQUE
	#include "YS_GLSL_ALPHA_CUTOFF_IN_FRAGMENT_SHADER.glsl"
#endif
#ifdef YSGLSL_VERTEX_FOG
	gl_FragColor.rgb=mix(fogColor.rgb,gl_FragColor.rgb,fogFactor);
#else
	#include "YS_GLSL_FOGCALCULATION_IN_FRAGMENTSHADER.glsl"
#endif
}
