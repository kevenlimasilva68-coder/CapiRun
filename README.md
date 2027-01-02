# CapiRun (Corrida da Capivara) — Edição 5: Expedição Brasil

Jogue direto no navegador, sem login:

**https://kevenlimasilva68-coder.github.io/CapiRun/**

Corrida 3D em Godot 4.3 com treze fases, doze animais, obstáculos, música e efeitos sonoros.

## Fases

1. Parque Ensolarado
2. Floresta de Outono
3. Praia Tropical
4. Cidade à Noite
5. Beira-Mar
6. Floresta Amazônica
7. Pantanal
8. Cataratas do Iguaçu
9. Lençóis Maranhenses
10. Rio no Carnaval
11. Cerrado Dourado
12. Chapada Diamantina
13. Jalapão

## Animais

- Capivara
- Tucano
- Tatu-Bola
- Mico-Leão
- Onça-Pintada
- Arara-Azul
- Bicho-Preguiça
- Tamanduá-Bandeira
- Lobo-Guará
- Arara-Juba
- Quati
- Ema

Desvie de barreiras, pedras, troncos, galhos baixos, poças de lama, carrinhos e cocos rolantes. Nas fases novas também aparecem Cipó Baixo, Raiz Gigante, Jacaré, Carro Alegórico, Quero-Quero e Sucuri. Colete moedas para desbloquear os outros animais.

A Fase do Rio (Rio no Carnaval) ficou mais acessível: velocidade inicial menor, menos obstáculos por onda, carro alegórico mais lento e cocos com menos avanço.

Os modelos 3D novos foram refeitos no Blender, com silhuetas reconhecíveis e cenários próprios para Cerrado, Chapada Diamantina e Jalapão. Os scripts e arquivos `.blend` estão em [`godot/tools/blender/`](godot/tools/blender/).

Nas fases novas o jogador continua no chão: no Cerrado há florada noturna do ipê e a Flor do Ipê, que atrai moedas; na Chapada há pedras rolantes e spray de cachoeira para pular; no Jalapão há fervedouros e troncos-ponte para saltar.

O céu de cada fase tem degradê, sol ou lua, nuvens macias e aves ao longe. O confete colorido voltou em todas as fases: peças chatas que giram e flutuam na paleta do lugar.

O código-fonte do projeto Godot está em [`godot/`](godot/). Os arquivos na raiz deste repositório são a exportação web (HTML5) publicada no GitHub Pages.
