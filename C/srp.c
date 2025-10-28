# include <stdio.h>
# include <string.h>

char input[20];
char stack[20];
int i = 0;
int top = -1;

void shift();
void reduce();

int main()
{
        printf("Enter the string (no spaces): ");
        scanf("%s", input);

        printf("\nShift Reduce Praser\n");
        printf("--------------------------\n");
        printf("Stack\t\tInput\t\tAction\n");
        printf("--------------------------\n");

        while(1){
                shift();
                int reduced;
		do{
			reduced = 0;
			int oldtop = top;

			reduce();

			if(top != oldtop){
				reduced = 1;
			}
		}while(reduced);

                if(strcmp(stack, "E") == 0 && input[i] == '\0'){
                        printf("%s\t\t%s\t\t Accepted\n", stack, input + i);
                        break;
                }
                if(strcmp(stack, "E") != 0 && input[i] == '\0'){
                        printf("%s\t\t%s\t\t Rejected\n", stack, input + i);
                        break;
                }
        }
        return 0;
}

void shift(){
        char temp[2];
        temp[0] = input[i];
        temp[1] = '\0';

        top++;
        stack[top] = input[i];
        stack[top + 1] = '\0';
        i++;

        printf("%s\t\t%s\t\tShift %s\n", stack, input + i, temp);
}


void reduce(){
        if(top >= 1 && stack[top] == 'd' && stack[top - 1] == 'i'){
                top -= 1;
                stack[top] = 'E';
                stack[top + 1] = '\0';
                printf("%s\t\t%s\t\tReduce E->id\n", stack, input + i);
                return;
        }

        if(top >=2 && stack[top] == ')' && stack[top - 1] == 'E' && stack[top - 2] == '('){
                top -= 2;
                stack[top] = 'E';
                stack[top + 1] = '\0';
                printf("%s\t\t%s\t\tReduce E->(E)\n", stack, input + i);
                return;
        }

        for(int j = 0; j <= top - 2; j++){
		if(stack[j] == 'E' && stack[j + 1] == '+' && stack[j + 2] == 'E'){
			stack[j] = 'E';
			stack[j + 1] = '\0';
			top = j;
			printf("%s\t\t%s\t\tReduce E->E+E\n", stack, input + i);
			return;
		}
	}

	for(int j = 0; j <= top - 2; j++){
		if(stack[j] == 'E' && stack[j + 1] == '*' && stack[j + 2] == 'E'){
			stack[j] = 'E';
			stack[j + 1] = '\0';
			top = j;
			printf("%s\t\t%s\t\tReduce E->E*E\n", stack, input + i);
			return;
		}
	}
}
