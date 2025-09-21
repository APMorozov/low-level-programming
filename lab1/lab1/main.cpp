#include <stdio.h>



int simplified_main() {

    char matrix[100000];
    int n = 2;
    int i = 0;
    int j;
    int k;

    printf("Simplified\n");
    scanf_s("%d", &k);
    --k;
pow_cycle_start:
    if (i >= k) goto pow_cycle_end;
    n = n * 2;
    ++i;
    goto pow_cycle_start;
pow_cycle_end:



    matrix[0] = 1;
    int sum_j_curr_size;
    int sum_i_curr_size;
    int mult_i_n;
    int neg_value;
    int mult_sum_n;
    int current_size = 1;
cycle1_start:
    if (current_size >= n) goto cycle1_end;
        i = 0;
    outer_cycle_start:
        if (i >= current_size) goto outer_cycle_end;
        j = 0;
        inner_cycle_start:
        if (j >= current_size) goto inner_cycle_end;
            sum_j_curr_size = j;
            sum_j_curr_size += current_size;
            mult_i_n = i;
            mult_i_n *= n;
            matrix[mult_i_n + sum_j_curr_size] = matrix[mult_i_n + j];
            sum_i_curr_size = i;
            sum_i_curr_size += current_size;
            mult_sum_n = sum_i_curr_size;
            mult_sum_n *= n;
            matrix[mult_sum_n + j] = matrix[mult_i_n + j];
            neg_value = -matrix[mult_i_n + j];
            matrix[mult_sum_n + sum_j_curr_size] = neg_value;
            ++j;
            goto inner_cycle_start;
        inner_cycle_end:
            ++i;
            goto outer_cycle_start;
    outer_cycle_end:
        current_size *= 2;
        goto cycle1_start;
cycle1_end:


    i = 0;
print_outer_cycle_start:
    if (i >= n) goto print_outer_cycle_end;
    j = 0;
print_inner_cycle_start:
    if (j >= n) goto print_inner_cycle_end;
            printf("%2d ", matrix[i*n + j]);
            ++j;
            goto print_inner_cycle_start;
        print_inner_cycle_end:
        printf("\n");
        ++i;
        goto print_outer_cycle_start;
print_outer_cycle_end:
    return 0;
}


int main() {
    int k;
    scanf_s("%d", &k);

    int n = 2;
    for (int i = 0; i < k - 1; ++i) {
        n = n * 2;
    }

    char matrix[100][100];
    matrix[0][0] = 1;

    int current_size = 1;
    while (current_size < n) {
        for (int i = 0; i < current_size; i++) {
            for (int j = 0; j < current_size; j++) {
                matrix[i][j + current_size] = matrix[i][j];
                matrix[i + current_size][j] = matrix[i][j];
                matrix[i + current_size][j + current_size] = -matrix[i][j];
            }
        }
        current_size *= 2;
    }
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            printf("%2d ", matrix[i][j]);
        }
        printf("\n");
    }

    simplified_main();
}
    