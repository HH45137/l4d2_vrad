//========= Copyright © 1996-2005, Valve Corporation, All rights reserved. ============//
//
// Purpose: Math primitives formerly implemented with 3DNow.
//
// 3DNow is long discontinued, so these routines are plain C++ now. The names
// are kept so existing call sites keep working.
//
//=====================================================================================//

#include <math.h>
#include <float.h>	// needed for flt_epsilon
#include "basetypes.h"
#include <memory.h>
#include "tier0/dbg.h"
#include "mathlib/mathlib.h"
#include "mathlib/vector.h"

// memdbgon must be the last include file in a .cpp file!!!
#include "tier0/memdbgon.h"

//-----------------------------------------------------------------------------
// Implementations of optimized routines:
//-----------------------------------------------------------------------------
float _3DNow_Sqrt(float x)
{
	Assert( s_bMathlibInitialized );
	return sqrtf( x );
}

// NJS FIXME: Need to test Recripricol squareroot performance and accuraccy
// on AMD's before using the specialized instruction.
float _3DNow_RSqrt(float x)
{
	Assert( s_bMathlibInitialized );

	return 1.f / _3DNow_Sqrt(x);
}


float FASTCALL _3DNow_VectorNormalize (Vector& vec)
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


void FASTCALL _3DNow_VectorNormalizeFast (Vector& vec)
{
	_3DNow_VectorNormalize( vec );
}


float _3DNow_InvRSquared(const float* v)
{
	Assert( s_bMathlibInitialized );

	float r2 = v[0] * v[0] + v[1] * v[1] + v[2] * v[2];
	if ( r2 < 1.f )
		r2 = 1.f;

	return 1.f / r2;
}
