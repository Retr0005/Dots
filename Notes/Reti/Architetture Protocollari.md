- *Insieme dei protocolli e delle loro interrelazioni che definiscono una architettura logica e fisica di comunicazione*

##### Modello a strati

- Un'architettura di rete definisce 
	- il processo di comunicazione 
	- le relazioni tra entita' coinvolte nella comunicazione 
	- le funzioni necessarie per la comunicazione 
- Si usano architetture *stratificate*
	- semplicita' di progetto 
	- raggruppamento in strati (o livelli) di funzioni simili per logica o tecnologia 
	- gerarchia tra strati
- L'idea di un'architettura modulare e stratificata e' simile ai principi di sviluppo modulare del codice 
	- pezzi riutilizzabili 
	- librerie senza dipendenze esterne 
	- costruzione "funzionale" dei servizi 
	- un'entita' di un certo strato costruisce le proprie funzioni sulla base delle funzioni dello strato sottostante e non in base a come queste funzioni sono realizzate
- Esistono molte architetture protocollari diverse: 
	- *ISO/OSI*
	- *TCP/IP*
	- *ISDN-B-ISDN*
	- ... 

##### Modello astratto ISO/OSI 

- acquisire concetti di base 
- avere un riferimento astratto su cui mappare i diversi modelli delle reti reali 
- imparare una terminologia precisa a cui riferirsi

- In astratto, una  rete e' composta di sistemi (terminali, nodi) collegati tra loro da mezzi trasmissivi

##### Strati o livelli 

- Ogni sistema e' composto da sottosistemi
- Ogni sottosistema realizza le funzioni proprie di uno strato tramite delle entita' 
- Ogni strato (o livello)
	- fornisce servizi allo strato superiore 
	- usando 
		- servizi dello strato inferiore 
		- le proprie funzioni
- Identificabili 
	- fornitori di servizio 
	- utenti del servizio 
	- punti di accesso al servizio
- Gli utenti del livello $N$ sono le $(N+1)$ entita'
- $(N+1)$ entita' cooperano e comunicano usando $N$ servizi 
- Gli $N$ servizi sono forniti dagli $N$ fornitori di servizio 
- Uno strato $N+1$ percepisce gli strati inferiori solo in quanti fornitori di un $N$ servizio 
- Tutti gli strati da $N$ in giu' sono una black box per le $(N+1)$ entita'

#### Protocolli 

- Lo scambio di informazioni tra entita' omologhe di sistemi diversi avviene con un *protocollo* 
- Il passaggio di dati tra entita' dello stesso sistema non e' un protocollo 

## Creazione e Gestione delle $PDU$

- In un sistema con $M$ livelli, i dati utente sono una $M-SDU$ e ricevono una $M-PCI$ per formare un $M-PDU$
	- $SDU\to$ *Service Data Unit* (payload/carico)
	- $PCI\to$ *Protocol Control Information* (intestazione/header)
	- $PDU\to$ *Protocol Data Unit* (pacchetto/trama/messaggio)
- La costruzione di una $PDU$ si chiama anche incapsulamento 
- Ogni livello inferiore tratta la $PDU$ del livello superiore come una busta chiusa a cui aggiungere solo un'intestazione 
- Nel passaggio da un $N$ livello ad un $N-1$ livello:
	- la $PDU$ diventa una $(N-1)SDU$ 
	- acquisisce una $(N-1)PCI$ (intestazione con informazioni di lavoro del livello)
- Nominalmente, prima della trasmissione, i dati ricevono tante intestazioni quanti sono gli strati attraversati nel sistema (incapsulamento dei dati)
- In ricezione, avviene il processo inverso (decapsulamento dei dati)
- Sulle unita' esiste la possibilita' di 
	- Segmentazione $\to$ spezzo una unita' dati in piu' parti 
	- Concatenazione $\to$ unisco piu' unita' dati in una piu' grande 
- La Segmentazione puo'avvenire:
	- costruendo piu' $N PDU$ da una $NSDU$
	- generando piu' $(N-1)SDU$ da una $NPDU$
- Analogamente per la concatenazione 

### Modello di Riferimento $ISO/OSI$

- *Open System Interconnection* e' recepito nei seguenti standard 
	- ISO IS 7498
	- CCITT X.200
- I principi fondamentali definiti dal modello di riferimento OSI sono oggi universalmente accettati 
- Cio' non significa che tutte le architetture di protocolli siano conformi al modelli OSI (opposto)

# Livelli OSI

#### Physical Layer 

- fornisce i mezzi meccanici, fisici, funzionali e procedurali per attivare, mantenere e disattivare le connessioni fisiche 
- ha il compito di effettuare il trasferimento delle cifre binarie scambiate dalle entita' di strato di collegamento 
- le unita' dati sono bit o simboli 
- definizione di codifiche di linea, connettori, livelli di tensione, ... 

#### Data Link Layer 

- fornisce i mezzi funzionali e procedurali per il trasferimento delle unita' dati tra entita' di stato rete e per fronteggiare malfunzionamenti dello strato fisico 
- funzioni fondamentali: 
	- rilevazione e recupero degli errori di trasmissione 
	- controllo di flusso 
	- delimitazione delle unita' dati

#### Network Layer 

- garantisce la consegna dell'informazione in qualunque punto terminale della rete 
- fornisce i mezzi per instaurare, mantenere e abbattere le connessioni tra entita' di livello trasporto 
- funzioni fondamentali:
	- *instradamento*
	- controllo di flusso e congestione
- E' il nostro livello di partenza

#### Transport Layer 

- colma le carenze di qualita' di servizio delle connessioni di strato rete
- funzioni fondamentali:
	- controllo d'errore
	- controllo di sequenza 
	- controllo di flusso e di congestione 
- esegue multiplazione e demultiplazione di connessioni 
- esegue la segmentazione dei dati in pacchetti e la loro ricomposizione a destinazione 

#### Session Layer 

- assicura alle entita' di presentazione una connessione di sessione 
- organizza il colloquio tra le entita' di presentazione 
- struttura e sincronizza lo scambio di dati in modo da poterlo sospendere, riprendere e terminare ordinatamente 
- maschere le interruzioni del servizio trasporto 
- *nell'architettura TCP/IP e' integrato nelle funzioni del livello applicativo*

#### Presentation Layer 

- risolve i problemi di compatibiilta' per quanto riguarda la rappresentazione dei dati da trasferire 
- risolve i problemi relativi alla trasformazione della sintassi dei dati 
- puo' fornire servizi di cifratura delle informazioni 
- *nell'architettura TCP/IP e' integrato nelle funzioni del livello applicativo*

#### Application Layer 

- fornisce ai processi applicativi i mezzi per accedere all'ambiente di comunicazione 
- offre un "linguaggio" di primitive che possono essere invocate con qualsiasi linguaggio di programmazione per ottenere i servizi di $TLC$
- in $TCP/IP$ e' molto spesso confuso con le applicazioni, anche perche' alcuni applicativi hanno preso il nome dal protocollo ($es$ $FTP$)

## TCP/IP 

- *applicazione* $\to$ di supporto alle applicazioni di rete ($FTP,SMTP,HTTP$)
- *trasporto* $\to$ trasferimento dei messaggi tra sistemi terminali ($TCP$,UDP)
- *rete* $\to$ instradamento dei pacchetti dalla sorgente alla destinazione ($IPv 4/v 6$)
- *link* $\to$ consegna dei pacchetti tra host (inclusi router) ($PPP,Eth$)
- *fisico* $\to$ trasferimento dei singoli bit

- Non tutti i nodi di rete implementano l'intero stack protocollare 
- I router non implementano mai (o quasi) i protocolli end-to-end (trasporto e applicazione) 
- Gli apparati Ethernet non implementano neanche il livello $IP$
- Tutti i nodi di rete elaborano in qualche modo gli header ($PCI$) di tutti i protocolli che implementano, cambiando le $PCI$ quando opportuno

Next [[Protocollo IP]]