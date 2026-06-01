# Braço Robótico de Coleta de Amostras

Projeto de braço robótico para simular uma operação de Docking & Retrieval em ambiente de microgravidade, utilizando Arduino Uno, dois servomotores e LED de status.

## Integrantes

- Caíque Walter Silva - RM550693

- Guilherme Nobre Bernardo - RM98604

- Guilherme Monteiro Espim - RM99499

- João Paulo Fonseca Zamperlini - RM99279

- Matheus José de Lima Costa - RM551157

## Componentes

- Arduino Uno
- 2 servomotores
- 1 LED verde
- 1 resistor de 220 ohms
- Fonte de 5V no simulador

## Pinagem

- Servo do braço: pino D9
- Servo da garra: pino D10
- LED de status: pino D13
- Alimentação dos servos: 5V
- GND comum para todos os componentes

## Comandos do Monitor Serial

- U: sobe o braço
- D: desce o braço
- O: abre a garra
- C: fecha a garra

## Funcionamento

O usuário envia comandos pelo Monitor Serial. O Arduino interpreta o comando e movimenta os servomotores para ângulos específicos. O LED de status pisca sempre que um comando válido é executado.

## Software de Modelagem

O modelo 3D pode ser feito no OpenSCAD, com peças paramétricas para a garra ou elos do braço robótico.

## Simulador

Link do projeto Wokwi: [Projeto Wokwi](https://wokwi.com/projects/465660346331853825)

## Documentação da Modelagem 3D 

Modelo 3D atualizado com engrenagens no estilo da referência enviada: dentes largos, corpo circular, furo central e espessura adequada para impressão 3D.

### Peças incluídas

- Base circular
- Suporte do servo do braço
- Braço principal vazado
- Antebraço vazado
- Suporte do servo da garra
- Garra esquerda
- Garra direita
- Engrenagem do braço 16 dentes
- Engrenagem da garra 12 dentes
- Suporte para Arduino Uno

### Medidas principais

| Peça | Medida |
|---|---|
| Base | 120 mm x 25 mm |
| Braço principal | 140 x 20 x 8 mm |
| Antebraço | 120 x 20 x 8 mm |
| Suporte Servo | 48 x 40 x 35 mm |
| Encaixe Suporte | 23.3 x 12.7 x 29 mm |
| Garra | abertura aproximada 45 mm |
| Engrenagem braço | 16 dentes, externo aprox. 46 mm, espessura 8 mm |
| Engrenagem garra | 12 dentes, externo aprox. 32 mm, espessura 6 mm |
| Furo padrão de parafuso | M3 = 3.2 mm |

### Diagramas

Diagrama e fotos das peças:

- ![Diagrama principal](images/expand.jpeg)
- ![Peças (vista)](images/peças.jpeg)



### Como abrir no FreeCAD

1. Abra o FreeCAD.
2. Vá em `Arquivo > Importar`.
3. Importe os arquivos `.STL` ou `.OBJ` da pasta `/stl` ou `/obj`.
4. Para editar parametricamente, abra os arquivos `.SCAD` da pasta `/scad` usando o workbench OpenSCAD do FreeCAD.
