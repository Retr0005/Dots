#### Telecomunicazioni 

- Si intende il trasporto dell'informazione attaverso sistemi di tipo elettromagnetico nello spazio
	- tensione/corrente su fili conduttori
	- onde radio (guidate e non)
	- segnali luminosi (guidati e non)
	- ... 
- ... e nel tempo 
	- dischi/nastri magnetici 
	- memorie e semiconduttori 
	- ... 
- Le somiglianze (tempo/spazio) sono sorprendenti

#### Morse e il telegrafo 

- Primo sistema "strutturato" (USA 1837) di comunicazione elettrica 
- Samuel Morse era un pittore 
- Diversi "precursori" artigianali o di derivazione "visiva" come le comunicazioni con bandiere tra le navi 
- Primo cavo telegrafico transoceanico funzionante: 1866 (UK-US)
	- 5 USD a parola, in funzione fino al 1960

#### Il telefono: Bell e Meucci 

- Il telefono analogico e' essenzialmente un trasduttore: trasforma l'ampiezza di un'onda di pressione in aria in una intensita' di corrente (e viceversa)
- Richiede amplificazione ogni pochi km e il rumore aumenta a ogni amplificatore 
- Con il telefono nascono le prime "reti" fatte di linee di   trasmissione e punti di commutazione (di circuito) che riservano le risorse

#### Radio: Marcni e Tesla 

- Marconi intuisce la possibilita' di modulare le onde elettromagnetiche
- Sviluppa prima il telegrafo senza fili, poi la telefonia via radio e il radar (che vende alla marina inglese, perche' quella italiana non lo reputa utile)
- Tesla contesta a Marconi la paternita' di alcune invenzioni

#### Dalle trasmissioni alle reti 

- Telegrafo, telefono, radio sono tutte tecnologie di trasmissione punto-punto (o broadcast)
- Per la telefonia e' pero' necessario mettere in contatto terminali specifici 
	- ammissione delle chiamate 
	- commutazione e ricerca di un percorso end to end
- Bell all'inizio pensava di collegare ogni telefono ad ogni altro 
- Soluzione non scalabile: $N$ clienti $\to$ $N(N-1)$ collegamenti - maglia completa 
- Nasce il nuovo mestiere: il/la centralinista
- Anche il "commutatore umano" non scala 
- Commutatori automatici pilotati dal telefono (dial) a impulsi (Strowger)
- Per le internazionali e intercontinentali la commutazione automatica (teleselezione) arriva solo tra il 1950-60

### Erlang: Gestione dei Clienti 

- Quanti "posizioni" devo avere in una centrale per gestire $N$ clienti?
- Quante linee di trasmissione mi servono per collegare due citta'?
- Quanto tempo dura una chiamata telefonica?
- *Come dimensiono un sistema di telecomunicazione?*
- Applicando la teoria delle probabilita' e la teoria di Markov, Erlang risolve il problema negli anni 10-20 del 900
- Fino all'avvento di Internet le reti di TLC saranno dimensionate usando i risultati di Erlang (teoria delle code)

### Shannon e la teoria dell'informazione 

- A parte la teoria di Erlang, l'evoluzione iniziale delle TLC e' molto "artigianale" 
	- segnali analogici 
	- trasduzione (microfoni/altoparlanti)
	- simboli alfabetici (Morse, Baudot)
	- telescrivente
	- TV analogica B/N a cavallo della WWII 
- Manca una teoria fondante 
- *Claude Shannon* pone le basi per comprendere la natura dell'informazione 
- Insieme a *Turing* e *Von Neumann* e' uno dei padri di tutta l'ingegneria dell'informazione e della computer science
- Partendo dalla teoria di Markov definisce quantitativamente l'informazione, l'informazione mutua e ne capisce i legami con l'entropia e quindi con l'energia
- Dal lavoro di Shannon consegue che l'informazione "analogica" non puo' esistere, perche' sarebbe infinita (con implicazioni probabilmente non ancora completamente comprese)
- Pone le basi per i teoremi del campionamento (rappresentazione numerica dei segnali analogici)
- Sempre partendo dalle teorie di Markov definisce il modello universale del canale di trasmissione numerico
- Se particolarizziamo il modello di Shannon per il caso in cui gli errori sono dovuti solamente al rumore introdotto dall'elettronica del ricevitore otteniamo il "famoso" canale *Additive White Gaussian Noise* (AWGN)
- In queste condizioni semplificate dalla teoria di Shannon e' possibile definire una capacita' massima di un canale trasmissivo:
$$
C=B\log_{2}\left( \frac{S}{N+1} \right)
$$
ove 
- $C\to$ capacita' di un canale trasmissivo in bit/s
- $B\to$ "banda" del canale definita in Hz 
- $S\to$ energia associata ad un singolo bit trasmesso 
- $N\to$ energia del rumore (gaussiano bianco)

## Kleinrock $\to$ Internet 

- Kleinrock, insieme a Postel, Cerf, Roberts, Baran, Tobagi, Gerla e molti altri, pone le basi teoriche per la commutazione di pacchetto e l'accesso a canali condivisi
- Di nuovo la teoria di Markov e' al centro dello sviluppo e i lavori di Erlang fanno da precursori 
- E' il passaggio fondamentale per arrivare alle reti TLC multiservizio e non orientate a una conversazione telefonica o alla diffusione (radio/TV)
- Attraverso le "reti di code" definisce un metodo quantitativo per dimensionare le reti di TLC a commutazione di pacchetto 
- Studia algoritmi e protocolli di instradamento (routing) dinamico 
	- argomento di CDR 
	- l'instradamento nelle reti telefoniche e' statico ancora oggi!
- Definisce i criteri e le prestazioni fondamentali dei protocolli di accesso multiplo a canali di trasmissione condivisi 
	- Ethernet 
	- 802.11(Wi-Fi) viene standardizzato nel 1999, Kleinrock ne ha definito il funzionamento e le prestazioni di base in un articolo del 1975

### Standardizzazione 

- Le telecomunicazioni e le reti in particolare hanno bisogno di standard per poter funzionare 
	- metodi, algoritmi e protocolli condivisi e identici tra tutti gli attori del sistema 
	- devono esistere "enti" preposti a definire gli standard di funzionamento
- Gli standard devono garantire l'interoperabilita', cosa che ha influenzato enormemente lo sviluppo delle TLC

##### ITU ed IETF

- La *International Telecomunication Union* e' un ente di standardizzazione legalmente riconosciuto (ONU) che regolamenta il funzionamento delle reti di telecomunicazione
	- Molte delle definizioni date nel corso sono riprese da standard ITU
	- Gli standard ITU si chiamano "recommendation"
- La *Internet Engineering Task Force* e' un ente di standardizzazione di fatto (non legalmente riconosciuto) che definisce il funzionamento dei protocolli che regolano il funzionamento di Internet
	- La maggior parte di questo corso e' legato agli standard di Internet $\to$ RFC

Next [[Internet]]