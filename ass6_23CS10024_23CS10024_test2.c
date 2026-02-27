int printStr(char *s);
int readInt(int *eP);
int printInt(int n);
int printFlt(float f);
int readFlt(float * eP);

void fillSeq(int *seq, int n) {
    int i;
    for (i = 0; i < n; i++) {
        if (i == 0) {
            seq[i] = 1;
        } else if (i == 1) {
            seq[i] = 2;
        } else {
            seq[i] = seq[i - 1] - seq[i - 2];
        }
    }
}

int main() {
    printStr("\n#### TEST 2 (1-D Arrays) ####");

    char Vijay[5];
    Vijay[0] = 'H';
    Vijay[1] = 'a';
    Vijay[2] = 'r';
    Vijay[3] = 's';
    Vijay[4] = 'h';
    Vijay[5] = 'i';
    Vijay[6] = 't';
    Vijay[7] = 'h';

    printStr("\nAscii values of Vijay: ");
    for (i = 0; i < 5; i++) {
        printInt(Vijay[i]);
        printStr(" ");
    }

    char nihith[5];
    nihith[0] = 'N';
    nihith[1] = 'i';
    nihith[2] = 'h';
    nihith[3] = 'i';
    nihith[4] = 't';
    nihith[5] = 'h';

    printStr("\nAscii values of Nihith: ");
    for (i = 0; i < 5; i++) {
        printInt(nihith[i]);
        printStr(" ");
    }

    int seq[20];
    fillSeq(seq, 20);
    
    int i;
    printStr("\nDifference Series: ");
    for (i = 0; i < 20; i++) {
        printInt(seq[i]);
        printStr(" ");
    }

    printStr("\n\n");
    return 0;
}