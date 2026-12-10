//========= Copyright � 1996-2005, Valve Corporation, All rights reserved. ============//
//
// Purpose: SSE Math primitives.
//
//=====================================================================================//

#include <math.h>
#include <float.h>	// needed for flt_epsilon
#include "basetypes.h"
#include <memory.h>
#include "tier0/dbg.h"
#include "mathlib/mathlib.h"
#include "mathlib/vector.h"
#include "sse.h"

// memdbgon must be the last include file in a .cpp file!!!
#include "tier0/memdbgon.h"


//-----------------------------------------------------------------------------
// SSE implementations of optimized routines:
//-----------------------------------------------------------------------------

float FASTCALL _SSE_VectorNormalize (Vector& vec)
{
	Assert( s_bMathlibInitialized );

	float radius = sqrtf( vec.x * vec.x + vec.y * vec.y + vec.z * vec.z );
	if ( radius > 0.f )
	{
		float invRadius = 1.f / radius;
		vec.x *= invRadius;
		vec.y *= invRadius;
		vec.z *= invRadius;
	}

	return radius;
}

void FastSinCos( float x, float* s, float* c )  // any x
{
	*s = sinf( x );
	*c = cosf( x );
}

// sse version
float FastCos( float x )
{
	return cosf( x );
}

// SSE Version of VectorTransform
void VectorTransformSSE(const float *in1, const matrix3x4_t& in2, float *out1)
{
	Assert( s_bMathlibInitialized );
	Assert( in1 != out1 );

	out1[0] = DotProduct( in1, in2[0] ) + in2[0][3];
	out1[1] = DotProduct( in1, in2[1] ) + in2[1][3];
	out1[2] = DotProduct( in1, in2[2] ) + in2[2][3];
}

void VectorRotateSSE( const float *in1, const matrix3x4_t& in2, float *out1 )
{
	Assert( s_bMathlibInitialized );
	Assert( in1 != out1 );

	out1[0] = DotProduct( in1, in2[0] );
	out1[1] = DotProduct( in1, in2[1] );
	out1[2] = DotProduct( in1, in2[2] );
}

