#include <cmath>

// these are stubs to fix asm whining about missing or mangled functions when i removed the ASM such as ftol things related to thilo schulz' asm files that he added
// fuck you, dont ever add asm again
// -paul 

extern "C" {

int qftolsse(float f)
{
    return (int)f;
}

int qvmftolsse(float f)
{
    return (int)f;
}

void qsnapvectorsse(float *v)
{
    v[0] = floorf(v[0] + 0.5f);
    v[1] = floorf(v[1] + 0.5f);
    v[2] = floorf(v[2] + 0.5f);
}

int qvmcall64(int *args)
{
    // Only used by compiled QVMs
    return 0;
}

}
