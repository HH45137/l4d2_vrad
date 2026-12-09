#include <windows.h>
#include <process.h>
#include <cstdio>
#include <cstring>
#include <string>
#include <vector>
#include "tier0/icommandline.h"

int VRAD_Main(int argc, char **argv);

// The MSVC spawn functions join arguments with spaces, so quote each one
// using the Windows CRT's backslash and quote rules.
static std::string QuoteArgument(const char *arg)
{
    std::string result(1, '"');
    size_t backslashes = 0;
    for (; *arg; ++arg)
    {
        if (*arg == '\\')
        {
            ++backslashes;
            continue;
        }
        result.append(*arg == '"' ? 2 * backslashes + 1 : backslashes, '\\');
        result += *arg;
        backslashes = 0;
    }
    result.append(2 * backslashes, '\\');
    result += '"';
    return result;
}

static int RunBoth(int argc, char **argv)
{
    char executable[32768];
    DWORD length = GetModuleFileNameA(NULL, executable, sizeof(executable));
    if (!length || length >= sizeof(executable))
    {
        std::fputs("vrad: could not locate the current executable\n", stderr);
        return 1;
    }

    const char *modes[] = { "-ldr", "-hdr" };
    int result = 0;
    for (const char *mode : modes)
    {
        std::vector<std::string> args;
        args.reserve(argc);
        args.push_back(QuoteArgument(executable));
        for (int i = 1; i < argc; ++i)
            args.push_back(QuoteArgument(_stricmp(argv[i], "-both") == 0 ? mode : argv[i]));

        std::vector<const char *> childArgv;
        childArgv.reserve(args.size() + 1);
        for (const std::string &arg : args)
            childArgv.push_back(arg.c_str());
        childArgv.push_back(NULL);

        const intptr_t status = _spawnv(_P_WAIT, executable, childArgv.data());
        if (status == -1)
        {
            std::perror("vrad: could not start lighting pass");
            return 1;
        }
        if (status != 0)
            result = static_cast<int>(status);
    }
    return result;
}

int main(int argc, char **argv)
{
    for (int i = 1; i < argc; ++i)
    {
        if (_stricmp(argv[i], "-both") == 0)
            return RunBoth(argc, argv);
    }

    CommandLine()->CreateCmdLine(argc, argv);
    return VRAD_Main(argc, argv);
}
