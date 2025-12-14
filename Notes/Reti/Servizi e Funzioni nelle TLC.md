##### Definizioni 

- *Comunicazione* $\to$ trasferimento di informazioni sedondo convenzioni prestabilite
- *Telecomunicazione* $\to$ qualsiasi trasmissione e ricezione di segnali che rappresentano segni, scrittura, immagini e suono, informazioni di qualsiasi natura, attraverso cavi, radio o altri sistemi ottici e elettromagnetici
- *Servizio di telecomunicazione* $\to$ cio' che viene offerto da un gestore pubblico o privato ai propri clienti al fine di soddisfare una speficica esigenza di telecomunicazione 
- *Funzioni in una rete di telecomunicazioni* $\to$ operazioni svolte all'interno della rete al fine di offrire i servizi 
- *Trasmissione* $\to$ il trasferimento di segnali che supportano informazione da un punto a uno o piu' altri punti 
- *Commutazione* $\to$ il processo di interconnesione di unita' funzionali, canali di trasmissione o circuiti di telecomunicazione per il tempo necessario per il trasferimento delle informazioni 
- *Segnalazione* $\to$ lo scambio di informazioni che riguardano l'apertura, il controllo e la chiusura di connessioni e la gestione di una rete di telecomunicazione
- *Servizi* offerti da una rete $\to$ possono essere classificati in base a scelte "qualitative":
	- orientati alla connessione o meno
	- diffusivi/interattivi 
	- conversazionali o meno 
	- multimediali o monomediali 
	- servizi di base/aggiuntivi 
- o "quantitativi":
	- quantita' di informazione da trasmettere 
	- ritardo di consegna 
	- perdita di informazione 
	- sincronizzazione tra sorgente e destinazione 
	- dimensione delle unita' di dati
	- ... 
- *Teoria dei segnali*: Banda $\to$ ampiezza spettrale di un segnale o di un canale trasmissivo, si misura in Hz 
- *Reti di telecomunicazione*: Banda $\to$ quantita' di dati per unita' di tempo, si misura in Mbit/s (comodita')
- *Capacita' di un canale* $\to$ massima velocita' trasmissiva (bit/s) del canale 
	- dipende dalla tecnologia con cui sono realizzati trasmettitore e ricevitore e dal "mezzo" trasmissivo 
	- Limite di Shannon per canali AWGN
- *Traffico Offerto* $\to$ quantita' di dati per unita' di tempo che una sorgente cerca di inviare in rete 
- *Traffico Smaltito (Throughput)* $\to$ prozione di traffico offerto che riesce ad essere consegnata correttamente alla destinazione

##### Ritardo di consegna (EtE)

- codifica dell'informazione 
- pacchettizzazione dell'informazione 
- accodamento nei buffer dell'host di trasmissione 
- ritardo di trasmissione ... include la propagazione del segnale 
- accodamento nei buffer in rete
- accodamento nei buffer dell'host di ricezione 
- accodamento nei buffer applicativi (playout buffer per il video)

#### Perdita di Informazione 

- Errori sui singoli bit (irrilevante a livello rete) 
- Perdita di pacchetti 
	- posso ritrasmetterli (comunicazioni affidabili)
	- accettare una degradazione del servizio 
- Si esprime come
	- probabilita' (a priori per caratterizzare la qualita' della telecomunicazione)
	- tasso di perdita (misura a posteriori)

Next [[Modalita' di Comunicazione e Topologie]]