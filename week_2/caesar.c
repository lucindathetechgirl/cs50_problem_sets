#include <cs50.h>
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, string argv[])
{
    // Step 1: the user must give exactly one key
    if (argc != 2)
    {
        printf("Usage: ./caesar key\n");
        return 1;
    }

    // Step 2: every character of the key must be a digit
    for (int i = 0, n = strlen(argv[1]); i < n; i++)
    {
        if (!isdigit(argv[1][i]))  
        {
            printf("Usage: ./caesar key\n");
            return 1;
        }
    }

    // Step 3: turn the key into a number from 0 to 25
    int k = atoi(argv[1]) % 26;

    // Step 4: ask for the message
    string plaintext = get_string("plaintext:  ");

    // Step 5: shift each letter and print the result
    printf("ciphertext: ");
    for (int i = 0, n = strlen(plaintext); i < n; i++)
    {
        char c = plaintext[i];

        if (isupper(c))
        {
            c = (c - 'A' + k) % 26 + 'A';
        }
        else if (islower(c))
        {
            c = (c - 'a' + k) % 26 + 'a';
        }

        printf("%c", c);
    }
    printf("\n");

    return 0;
}
