#include <stdio.h>

float calculator(float a, float b, char opt);

int main(void)
{
    float a, b;
    char opt;

    do {
        printf("Ingrese la operacion:\na. Suma\nb. Resta\nc. Multiplicacion\nd. Division\n");
        scanf(" %c", &opt);

        if (opt != 'a' && opt != 'b' && opt != 'c' && opt != 'd') {
            printf("\nOperacion incorrecta.\n");
        }
    } while (opt != 'a' && opt != 'b' && opt != 'c' && opt != 'd');

    printf("\nIngrese el primer valor: ");
    scanf("%f", &a);

    do {
        printf("Ingrese el segundo valor: ");
        scanf("%f", &b);

        if (opt == 'd' && b == 0) {
            printf("Error. El divisor no puede ser cero.\n");
        }
    } while (opt == 'd' && b == 0);
    
    printf("\nEl resultado final es: %.2f\n", calculator(a, b, opt));

    return 0;
}

float calculator(float a, float b, char opt)
{
    switch (opt) {
        case 'a': return a + b;
        case 'b': return a - b;
        case 'c': return a * b;
        case 'd': return a / b;
        default: return 0;
    }
}