#include "print_str.h"

#define SIZE(x) (sizeof(x)/sizeof(x[0]))

int main(void)
{
    // Definicion del string a imprimir
    char str[] = "Hello, World!\n";

    // Imprimir el string en pantalla
    print_str(str, SIZE(str) - 1);

    return 0;
}