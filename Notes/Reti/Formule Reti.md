## CSMA/O Persistente e ALOHA 

*Analisi di prestazione nei protocolli di accesso a mezzo casuale*

| Formula                                  | Descrizione                                                                                                               | Variabili                                                                                                                   |
| ---------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| $R=\frac{L}{T}$                          | *Bitrate (Velocita' di trasmissione* $\to$ qta' di dati trasmessi per unita' di tempo                                     | $R\left[ \frac{Bit}{s} \right]\to$ Bitrate, $L[Bit]\to$ dimensione del pacchetto, $T[s]\to$ tempo di trasmissione pacchetto |
| $V=\frac{D}{T_{P}}$                      | *Velocita' di propagazione* $\to$ velocita' con cui un segnale si propaga nel mezzo                                       | $V\left[ \frac{m}{s} \right]\to$ velocita' di propagazione, $D[m]\to$ distanza, $T_{P}[s]\to$ tempo di propagazione         |
| $T_{utile}=T_{tx}+T_{P}$                 | *Tempo utile* $\to$ tempo totale necessario affinche' un pacchetto sia trasmesso e il primo bit raggiunga il destinatario | $T_{utile}\to$ tempo utile, $T_{tx}\to$ tempo di trasmissione                                                               |
| $P_{C}=1-P_{S}$                          | *Probabilita' di collisione* $\to$ evento complementare alla probabilita' di successo                                     | $P_{C}\to$ prob. collisione, $P_{S}\to$ prob no collisioni                                                                  |
| $P_{S}=e^{-G\cdot \frac{T_{P}}{T_{tx}}}$ | *Probabilita' di successo* $\to$ dipende dal carico offerto e dal rapporto tra tempo di propagazione e di trasmissione    | $P_{S}\to$ prob. no collisioni, $G\to$ carico offerto dal canale (tentativi totali per unita' di tempo)                     |
| $G=\lambda T_{tx}$                       | *Carico offerto* $\to$ numero medio di tentativi per trasmissione durante il tempo di trasmissione di un pacchetto        | $G\to$ carico offerto, $\lambda \to$ tasso di arrivo dei pacchetti (media),                                                 |
## Throughput ($S$) e Capacita'

*Velocita' effettiva con cui i dati utili vengono trasmessi attraverso la rete* 

| Formula                               | Descrizione                                    | Variabili                                                                                         |
| ------------------------------------- | ---------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| $S=G \cdot P_{S}$                     | *Throughput (generale)*                        | $G\to$ carico offerto, $P_{S}\to$ prob successo                                                   |
| $B=\eta \cdot C$                      | *Bitrate effettivo*                            | $\eta \to$ efficienza del protocollo, $C\to$ capacita del canale                                  |
| $S=\frac{T_{tx}}{T_{tx}+T_{wt}}$      | *Throughput (prop)*                            | $T_{tx}+T_{wt}\to$ tempo totale del ciclo (trasmissione+attesa/overhead)                          |
| $S=\frac{G}{G+1}$                     | *Throughput (protocollo Stop-and-Wait ideale)* | $G\to$ parametro che rappresenta il rapporto $\frac{T_{prop}}{T_{tx}}$                            |
| $S=\frac{DIM_{pl}}{DIM_{tot}}\cdot C$ | *Throughput (in base all'overhead*             | $DIM_{pl}\to$ dimensione dei dati utili, $DIM_{tot}\to$ dimensione totale del frame (dati+header) |
## Collisioni in Ethernet (CSMA/CD)

*Ethernet utilizza il meccanismo dell'Algoritmo Binario Esponenziale (BEB) per gestire le collisioni, dove la finestra di backoff raddoppia ad ogni collisione*

| Formula                                       | Descrizione                                                                                                                                                                                                    |
| --------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| $P_{C}=\frac{1}{2^{(m-1)}}$                   | *Probabilita' di scegliere uno slot specifico in una finestra di $2^{m-1}$ slot disponibili dopo la $m$-esima collisione, dove $2^{m}$ e' la dimensione della finestra di backoff (che va da $0$ a $2^{m}-1$)* |
| $P_{C}=1\left( \frac{100}{100} \right)$       | *Dopo la prima collisione $m=1$ la finestra e' $2=2$ slot. La probabilita' di collisione e' considerata $1$ perche' il primo tentativo ha fallito*                                                             |
| $P_{C}=.5\left( \frac{50}{100} \right)$       | *Dopo la seconda collisione $m=2$, la finestra e' $2^{2}=4$ slot. La probabilita' di collisione in questo specifico contesto e' del $50$%*                                                                     |
| $P_{tot}=P_{C_{1}}\cdot \dots\cdot P_{C_{n}}$ | *La probabilita' che si verifichino $n$ collisioni consecutive e' il prodotto delle probabilita' di collisione ad ogni passo*                                                                                  |
## Collisioni in Wi-Fi (CSMA/CA)

*Il Wi-Fi (802.11) utilizza il CSMA/CA e un diverso meccanismo di backoff*

| Formula                       | Descrizione                                     |
| ----------------------------- | ----------------------------------------------- |
| $P_{C}=\frac{1}{2^{(5+m-1)}}$ | *Probabilita' di collisione in Wi-Fi*           |
| $CW_{min}=2^{5}-1$            | *Dimensione iniziale della finestra di backoff* |
## Protocolli, Efficienza e RTO 

*Analisi dell'efficienza ($\eta$) e la gestione dei timeout di ritrasmissione (RTO) nei protocolli di trasporto*

| Formula                                             | Descrizione                                                                         | Variabili                                                                                                            |
| --------------------------------------------------- | ----------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| $\eta=\frac{\frac{W \cdot L}{C}}{RTT+\frac{L}{C}}$  | *Efficienza di un protocollo a finestra scorrevole* $\to$ *misura l'uso del canale* | $W\to$ dimensione della finestra, $RTT\to$ *Round Trip Time*, $\frac{L}{C}\to$ tempo di trasmissione di un pacchetto |
| $T_{hr}=\eta \cdot C$                               | *Throughput teorico/efficace* $\to$ *tp massimo raggiungibile*                      |                                                                                                                      |
| $\eta = \frac{T_{utile}}{T_{pc}}$                   | *Efficienza (alt)*                                                                  | $T_{utile}\to$ tempo di trasmissione dei dati, $T_{pc}\to$ tempo totale per un ciclo di trasmissione/ricezione       |
| $T_{hr}=\frac{N_{frame} \cdot \frac{L}{C}}{T_{pc}}$ | *Throughput (alt)*                                                                  | $N_{f rame}\to$ numero di frame trasmessi                                                                            |
## RTO 

*Recovery Time Objective*

| Formula                                                                        | Definizione     | Spiegazione                                                                                                                                                                                    |
| ------------------------------------------------------------------------------ | --------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| $RTO=3 \cdot RTT$                                                              | *RTO fisso*     | Stima fissa e semplificata per il timeout di ritrasmissione                                                                                                                                    |
| $SRTT=\frac{7}{8}\cdot SRTT_{prev} +\frac{1}{8} \cdot RTT$                     | *RTO variabile* | *Smooth RTT* $\to$ media esponenziale pesata del $RTT$, dove si da' piu' peso alla stima precedente e meno al nuovo $RTT$ misurato                                                             |
| $RTT_{var}=\frac{3}{4} \cdot RTT_{var_{prev}}+\frac{1}{4}\cdot \| SRTT-RTT \|$ |                 |                                                                                                                                                                                                |
| $RTO=SRTT+max(G,4\cdot RTT_{var})$                                             |                 | *Final RTO* $\to$ formula finale per $RTO$, somma della media lisciata e un margine di sicurezza, ovvero il massimo tra un valore minimo $G$ e quattro volte la variazione stimata $RTT_{var}$ |
