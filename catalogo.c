/* catalogo.c - selecao de produtos com laco + if, para comparar com filter.
 * Compilar: gcc -Wall -o catalogo catalogo.c   |   Executar: ./catalogo
 */
#include <stdio.h>
#include <string.h>

typedef struct {
    const char *nome;
    const char *categoria;
    double preco;
    int estoque;
} Produto;

/* Equivalente a porCategoria: o chamador fornece o vetor de saida e o
 * tamanho maximo; a funcao devolve quantos produtos copiou. */
int porCategoria(const char *cat, const Produto in[], int n, Produto out[], int max) {
    int k = 0;                                   /* contador mutavel */
    for (int i = 0; i < n; i++) {                /* indice mutavel   */
        if (strcmp(in[i].categoria, cat) == 0 && k < max) {
            out[k] = in[i];
            k++;
        }
    }
    return k;
}

/* Equivalente a faixaDePreco. */
int faixaDePreco(double min, double max, const Produto in[], int n, Produto out[], int cap) {
    int k = 0;
    for (int i = 0; i < n; i++) {
        if (in[i].preco >= min && in[i].preco <= max && k < cap) {
            out[k++] = in[i];
        }
    }
    return k;
}

/* Versao "filtro generico" em C: precisa de ponteiro para funcao
 * e so funciona para Produto (nao e polimorfica como filter). */
int filtrar(int (*pred)(Produto), const Produto in[], int n, Produto out[], int cap) {
    int k = 0;
    for (int i = 0; i < n; i++) {
        if (pred(in[i]) && k < cap) out[k++] = in[i];
    }
    return k;
}

int temEstoque(Produto p) { return p.estoque > 0; }

void imprimir(const char *titulo, const Produto v[], int n) {
    printf("%s (%d):", titulo, n);
    for (int i = 0; i < n; i++) printf(" %s", v[i].nome);
    printf("\n");
}

int main(void) {
    Produto cat[] = {
        {"Mouse", "info", 80, 5},
        {"Teclado", "info", 150, 0},
        {"Livro", "papelaria", 60, 3},
    };
    int n = sizeof cat / sizeof cat[0];
    Produto res[3];
    int k;

    k = porCategoria("papelaria", cat, n, res, 3);
    imprimir("porCategoria papelaria", res, k);

    k = faixaDePreco(70, 200, cat, n, res, 3);
    imprimir("faixaDePreco 70 200", res, k);

    k = filtrar(temEstoque, cat, n, res, 3);
    imprimir("disponiveis", res, k);
    return 0;
}
