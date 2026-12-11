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
    