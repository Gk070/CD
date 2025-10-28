# include <stdio.h>
# include <string.h>
# include <ctype.h>

char input[20];
int i, error;
void E();
void EPrime();
void T();
void TPrime();
void F();

int main(){
	i = 0;
	error = 0;
	printf("Enter an arithmetic expression: ");
	scanf("%[^\n]", input);
	E();
	if(strlen(input) == i && error == 0)
	{
		printf("Accepted\n");
	}
	else
	{
		printf("Rejected\n");
	}
}

void E(){
	T();
	EPrime();
}

void EPrime(){
	if(input[i] == '+' || input[i] == '-'){
		i++;
		T();
		EPrime();
	}
}

void T(){
	F();
	TPrime();
}

void TPrime(){
	if(input[i] == '*' || input[i] == '/'){
		i++;
		F();
		TPrime();
	}
}

void F(){
	if(isalnum(input[i])){
		i++;
	}
	else if(input[i] == '('){
		i++;
		E();
		if(input[i] == ')'){
			i++;
		}
		else{
			error = 1;
		}
	}
	else{
		error = 1;
	}
}
