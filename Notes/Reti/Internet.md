#### Che cos'e' Internet?

- Infrastruttura di telecomunicazione per applicazioni distribuite
- Servici (TLC) forniti alle applicazioni: 
	- servizio affidabile dalla sorgente alla destinazione 
	- servizio best-effort senza connesione
- Un *insieme di protocolli* $\to$ definisce il formato e l'ordine dei messaggi scambiati fra due o piu' entita' in comunicazione 
	- $ie$ TCP, IP, HTTPPPPPPP, Skype, Ethernet

##### Architettura Client-Server vs Peer-to-Peer 
- *Terminali* $\to$ fanno girare programmi applicativi, sono situati all'estremita' di Internet 
- $CS$ $\to$ l'host client richiede e riceve un servizio da un programma server in esecuzione su un altro terminale 
- $PtP$ $\to$ uso limitato di server dedicati, rete overlay

##### Infrastruttura della rete 
- In *periferia* $\to$ applicazioni e sistemi terminali, reti e dispositivi fisici, collegamenti cablati e wireless 
- Al *centro* $\to$ router interconnessi, collegamenti ad alta capacita'

## Protocollo 

*Un protocollo definisce il formato e l'ordine dei messaggi scambiati tra due o piu' entita' in comunicazione, cosi' come le azioni intraprese in fase di trasmissione e/o ricezione di un messaggio o di un altro evento*

##### Componenti di un Protocollo 

- *Sintassi*
	- Insieme dei formati che consentono il riconoscimento del messaggio 
	- A livello fisico si tratta di segnali, correnti, tensioni, ... 
	- A livelli piu' alti di numero di bit/byte, significato di campi, tag etc 
- *Semantica* 
	- Algoritmi che definiscono il funzionamento di un protocollo, es se un pacchetto viene perso allora bisogna ritrasmetterlo 
- *Temporizzazione* 
	- Logica temporale di funzionamento di un protocollo, timeout, eventi etc

- Un protocollo e' un modo di comunicare tra due entita' astratte, e viene definito tra due entita'*pari*, in quanto parlanti la stessa lingua
- Internet *NON* e' un protocollo, ma l'insieme delle reti e dei servizi basati sull'architettura protocollare chiamata *TCP/IP*

#### Architettura Protocollare (pila/stack)

- Insieme dei protocolli e delle loro interrelazioni che definiscono un'architettura logica e fisica di telecomunicazione

Next [[Servizi e Funzioni nelle TLC]]