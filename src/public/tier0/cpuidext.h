#ifndef CPUIDEXT_H
#define CPUIDEXT_H

// Portable CPUID helper.
//
// The compiler intrinsic handles the whole register save and restore, so no
// inline assembly is needed. Unlike the plain __cpuid intrinsic, __cpuidex
// also sets ECX, which the extended CPUID leaves require.

#include <stdint.h>

#if defined(_MSC_VER) || defined(__clang__)

#include <intrin.h>

// Run CPUID with ECX = 0 and return the four result registers.
#define CPUID( leaf, eax, ebx, ecx, edx )                                    \
	do                                                                         \
	{                                                                          \
		int cpuRegs[4];                                                         \
		__cpuidex( cpuRegs, (int)( leaf ), 0 );                                 \
		(eax) = (uint32)cpuRegs[0];                                             \
		(ebx) = (uint32)cpuRegs[1];                                             \
		(ecx) = (uint32)cpuRegs[2];                                             \
		(edx) = (uint32)cpuRegs[3];                                             \
	} while ( 0 )

#elif defined(__GNUC__)

#include <cpuid.h>

#define CPUID( leaf, eax, ebx, ecx, edx )                                    \
	do                                                                         \
	{                                                                          \
		unsigned int cpuRegs[4];                                                \
		__cpuid( (unsigned int)( leaf ), cpuRegs[0], cpuRegs[1], cpuRegs[2], cpuRegs[3] ); \
		(eax) = (uint32)cpuRegs[0];                                             \
		(ebx) = (uint32)cpuRegs[1];                                             \
		(ecx) = (uint32)cpuRegs[2];                                             \
		(edx) = (uint32)cpuRegs[3];                                             \
	} while ( 0 )

#else

#define CPUID( leaf, eax, ebx, ecx, edx )                                    \
	do                                                                         \
	{                                                                          \
		(eax) = 0;                                                              \
		(ebx) = 0;                                                              \
		(ecx) = 0;                                                              \
		(edx) = 0;                                                              \
	} while ( 0 )

#endif

#endif // CPUIDEXT_H
