/// OBJ_CUTSCENE_ARVORE - CREATE

// Usa coordenadas de tela para a interface desta cena.
display_set_gui_maximise();

etapa = 0;
tempo_espera = 0;

falas_criancas = [
    "Criança 1: Olha só pra ele! Tá todo enrolado!",
    "Criança 2: Que gato feio...",
    "Criança 3: Ainda por cima é preto! Que bicho esquisito.",
    "Criança 1: Fica aí então, gato bobo!"
];

falas_celeste = [
    "Celeste: Ei! O que vocês estão fazendo?!",
    "Celeste: Isso não tem graça nenhuma!",
    "Celeste: Você aí! Larga essa pedra!",
    "Celeste: Ele não fez nada pra vocês!"

];

// Dialogos antes das criancas irem embora
falas_saida = [
    "Criança 2: Ué? Quem é você?",
    "Criança 1: A gente só tava brincando!",
    "Celeste: Brincando? Olha como ele tá tremendo!",
    "Criança 3: Aff, que menina chata...",
    "Criança 1: Vamos embora, gente. Perdeu a graça."
];

// Identifica quem fala em cada dialogo
// 0 = Celeste
// 1, 2 e 3 = Criancas

autores_saida = [2, 1, 0, 3, 1];

indice_fala = 0;
fala_ativa = false;

global.crianca_falando = 0;

falas_gato = [
    "Celeste: Ei, pequenininho... Eles já foram embora.",
    "Celeste: Eu sei que você tá assustado...",
    "Celeste: Não se preocupa, eu vou tirar você daí."
];

falas_resgate = [
    "Celeste: Isso... Calma, pequenininho.",
    "Celeste: Tá vendo? Eu não vou machucar você.",
    "Celeste: Pode vir... Eu prometo que vou te segurar."
];

falas_despedida_gato = [
    "Celeste: Prontinho... Agora você tá seguro.",
    "Celeste: Hm? Tá se mexendo tanto... Quer descer?",
    "Celeste: Tudo bem, pequenininho... Pode ir."
];

falas_final_arvore = [
    "Celeste: Se cuida, pequenininho... Espero que ninguém mais te machuque.",
    "Celeste: Ah! Quase esqueci dos livros da Hope!",
    "Celeste: Preciso voltar para a biblioteca."
];