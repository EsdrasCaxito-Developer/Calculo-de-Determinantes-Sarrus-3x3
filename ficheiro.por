programa
{
	inclua biblioteca Util --> u
	
	funcao cadeia somaDiagonalDeterminante(inteiro matriz[][], inteiro aux[][]){
		inteiro d1 = 0, d2 = 0, sm = 0
		
		para(inteiro i=0; i<3; i++){
			escreva("\n+-------+-------+-------+\n")
			para(inteiro j=0; j< 3; j++){
		
				escreva("| ", matriz[i][j], "\t")
			}
			escreva("|\n")
		}
		escreva("\n+-------+-------+-------+\n")
		
		d1 = (matriz[0][0] * matriz[1][1] * matriz[2][2]) + (matriz[1][0] * matriz[2][1] * aux[0][2]) + (matriz[2][0] * aux[0][1] * aux[1][2])
		d2 = (matriz[0][2] * matriz[1][1] * matriz[2][0]) + (matriz[1][2] * matriz[2][1] * aux[0][0]) + (matriz[2][2] * aux[0][1] * aux[1][0])	
		sm = d1 - d2  
		
		retorne ("\nDeterminante da matriz: "+sm)
		
	}
	funcao inicio ()
	{
		inteiro matriz[3][3], aux[2][3]
		caracter r
		escreva("Deseja preenchê-la manualmente[s/n]: ")
		leia(r)
		escreva("\n")
		
		para(inteiro i=0; i<3; i++){
			para(inteiro j=0; j< 3; j++){
				//escreva("\nA[", i+1, j+1, "]: ")
				//leia(matriz[i][j])
				se(r == 's'){
					escreva("[", i+1, ",", j+1, "]: ")
					leia(matriz[i][j])		
				}
				senao{
					matriz[i][j] = u.sorteia(10, 50)					
				}
				se(i < 2){
					aux[i][j] = matriz[i][j]
				}
			}
		}
		escreva("\n")
		escreva(somaDiagonalDeterminante(matriz, aux))
		
	}
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 1209; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */