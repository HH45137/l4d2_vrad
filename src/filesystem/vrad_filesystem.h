#ifndef VRAD_FILESYSTEM_H
#define VRAD_FILESYSTEM_H

#include "tier1/interface.h"

// The built-in stdio filesystem factory. The caller owns Connect/Init/Shutdown.
CreateInterfaceFn VRAD_FileSystemFactory();

#endif
