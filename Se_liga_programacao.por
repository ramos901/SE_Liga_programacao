programa
{
    cadeia nomes[100]
    real notas[100][4]
    inteiro faltas[100]
    inteiro quantidade = 5

    funcao inicio()
    {
        inteiro opcao

        carregarAlunos()

        faca
        {
            escreva("\n========== BOLETIM ESCOLAR ==========\n")
            escreva("1 - Cadastrar aluno\n")
            escreva("2 - Registrar notas e faltas\n")
            escreva("3 - Listar boletim geral\n")
            escreva("4 - Consultar aluno\n")
            escreva("5 - Relatorio de aprovacao\n")
            escreva("0 - Sair\n")
            escreva("Escolha uma opcao: ")
            leia(opcao)

            escolha(opcao)
            {
                caso 1:
                    cadastrarAluno()
                    pare

                caso 2:
                    registrarNotas()
                    pare

                caso 3:
                    listarBoletim()
                    pare

                caso 4:
                    consultarAluno()
                    pare

                caso 5:
                    relatorio()
                    pare

                caso 0:
                    escreva("\nSistema encerrado!\n")
                    pare

                caso contrario:
                    escreva("\nOpcao invalida!\n")
            }

        } enquanto(opcao != 0)
    }

    funcao carregarAlunos()
    {
        nomes[0] = "Ana"
        nomes[1] = "Carlos"
        nomes[2] = "Mariana"
        nomes[3] = "Joao"
        nomes[4] = "Pedro"

        para(inteiro i = 0; i < 5; i++)
        {
            faltas[i] = 0

            para(inteiro j = 0; j < 4; j++)
            {
                notas[i][j] = 0
            }
        }
    }

    funcao cadastrarAluno()
    {
        se(quantidade < 100)
        {
            escreva("\nNome do aluno: ")
            leia(nomes[quantidade])

            faltas[quantidade] = 0

            para(inteiro j = 0; j < 4; j++)
            {
                notas[quantidade][j] = 0
            }

            quantidade++

            escreva("\nAluno cadastrado com sucesso!\n")
        }
        senao
        {
            escreva("\nLimite de alunos atingido!\n")
        }
    }

    funcao registrarNotas()
    
{
       inteiro codigo
       real nota
       inteiro totalFaltas


       listarNomes()


       escreva("\nDigite o numero do aluno: ")
       leia(codigo)


       se(codigo >= 1 e codigo <= quantidade)
       {
           para(inteiro j = 0; j < 4; j++)
           {
               faca
               {
                   escreva("Nota do ", j + 1, " bimestre (0 a 10): ")
                   leia(nota)


                   se(nota < 0 ou nota > 10)
                   {
                       escreva("Nota invalida!\n")
                   }


               } enquanto(nota < 0 ou nota > 10)


               notas[codigo - 1][j] = nota
           }


           faca
           {
               escreva("Quantidade de faltas: ")
               leia(totalFaltas)


               se(totalFaltas < 0)
               {
                   escreva("Quantidade invalida!\n")
               }


           } enquanto(totalFaltas < 0)


           faltas[codigo - 1] = totalFaltas


           escreva("\nNotas e faltas registradas!\n")
       }
       senao
       {
           escreva("\nAluno nao encontrado!\n")
       }
   }


   funcao listarNomes()
   {
       escreva("\n======= ALUNOS CADASTRADOS =======\n")


       para(inteiro i = 0; i < quantidade; i++)
       {
           escreva(i + 1, " - ", nomes[i], "\n")
       }
   }


   funcao real calcularMedia(inteiro indice)
   {
       real soma = 0


       para(inteiro j = 0; j < 4; j++)
       {
           soma = soma + notas[indice][j]
       }


       retorne soma / 4
   }


   funcao cadeia obterSituacao(inteiro indice)
   {
       real media


       media = calcularMedia(indice)


       se(media >= 7)
       {
           retorne "Aprovado"
       }
       senao se(media >= 5)
       {
           retorne "Recuperacao"
       }
       senao
       {
           retorne "Reprovado"
       }
   }


   funcao listarBoletim()
   {
       escreva("\n============ BOLETIM GERAL ============\n")


       para(inteiro i = 0; i < quantidade; i++)
       {
           escreva("\nAluno: ", nomes[i], "\n")


           para(inteiro j = 0; j < 4; j++)
           {
               escreva("Nota ", j + 1, ": ", notas[i][j], "\n")
           }


           escreva("Faltas: ", faltas[i], "\n")
           escreva("Media: ", calcularMedia(i), "\n")
           escreva("Situacao: ", obterSituacao(i), "\n")
           escreva("---------------------------------------\n")
       }
   }


   funcao consultarAluno()
   {
       inteiro codigo


       listarNomes()


       escreva("\nDigite o numero do aluno: ")
       leia(codigo)


       se(codigo >= 1 e codigo <= quantidade)
       {
           escreva("\n======= CONSULTA DO ALUNO =======\n")
           escreva("Nome: ", nomes[codigo - 1], "\n")
           escreva("Media: ", calcularMedia(codigo - 1), "\n")
           escreva("Faltas: ", faltas[codigo - 1], "\n")
           escreva("Situacao: ", obterSituacao(codigo - 1), "\n")
       }
       senao
       {
           escreva("\nCodigo de aluno invalido!\n")
       }
   }


   funcao relatorio()
   {
       inteiro aprovados = 0
       inteiro recuperacao = 0
       inteiro reprovados = 0


       para(inteiro i = 0; i < quantidade; i++)
       {
           se(calcularMedia(i) >= 7)
           {
               aprovados++
           }
           senao se(calcularMedia(i) >= 5)
           {
               recuperacao++
           }
           senao
           {
               reprovados++
           }
       }


       escreva("\n========== RELATORIO ESCOLAR ==========\n")
       escreva("Total de alunos: ", quantidade, "\n")
       escreva("Aprovados: ", aprovados, "\n")
       escreva("Em recuperacao: ", recuperacao, "\n")
       escreva("Reprovados: ", reprovados, "\n")
       escreva("=======================================\n")
   }
}



