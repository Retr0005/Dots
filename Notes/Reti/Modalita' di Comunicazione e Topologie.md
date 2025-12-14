#### Definizioni 

- *Rete* $\to$ insieme di *nodi* e *canali* che fornisce un collegamento tra due o piu' punti per permettere la telecomunicazione tra essi $\to$ *Grafi*
- Si chiama *nodo* un punto in cui avviene la commutazione (un router in Internet)
- Si chiama *canale* un mezzo di trasmissione oppure un collegamento logico, tramite diversi mezzi di trasmissione
- I canali di Internet sono sempre, concettualmente, canali logici e non un mezzo trasmissivo, i nodi possono essere router o host e il canale che li collega e' l'insieme di tutto quello che consente la consegna di un pacchetto IP

## Tipi di Canale 

- *Canale Punto-Punto* $\to$ due soli nodi collegati agli estremi del canale
- *Canale Multi-Punto* $\to$ piu' nodi collegati ad un unico canale, spesso *master-slave* 
- *Canale Broadcast* $\to$ Un unico canale di comunicazione, condiviso da tutti i nodi 
	- l'informazione inviata da un nodo e' ricevuta da tutti gli altri 
	- I dati trasmessi devono contenere l'indirizzo del nodo destinazione

# Topologia 

- La disposizione di nodi e canali definisce la *topologia* della rete di telecomunicazione 
- Una topologia di rete e' definita da una grafo $G=(V,A)$
	- $V\to$ insieme dei vertici (nodi)
	- $A\to$ insieme degli archi (canali)
- Gli archi possono essere:
	- diretti (segmenti orientati $\to$ canali unidirezionali)
	- non diretti (segmenti non orientati $\to$ canali bidirezionali)
- Definiamo $N=| V |$, $C=| A |$ tutti canali bidirezionali

#### Maglia Completa 
$$
C=\frac{N(N-1)}{2}
$$
- *Vantaggio* $\to$ tolleranza ai guasti (molti percorsi tra due nodi)
- *Svantaggio* $\to$ elevato numero di canali 
- Esistono molti percorsi alternativi, ma un solo percorso diretto 
- Esiste una scelta ovvia di percorso a minima distanza 
- E' usata solo quando i nodi sono pochi oppure nelle reti logiche dove il canale non implica l'uso di risorse fisiche (P2P)

#### Albero 
$$
C=N-1
$$
- *Vantaggio* $\to$ basso numero di canali 
- *Svantaggio* $\to$ vulnerabilita' ai guasti (solo un percorso tra due nodi)
- E' usata per ridurre i costi e semplificare la stesura dei canali
- Esiste una sola scelta di percorso tra ogni coppia di nodi

#### Stella 
$$
C=N
$$
- *Vantaggio* $\to$ basso numero di canali 
- *Svantaggio* $\to$ vulnerabilita' ai guasti del centro della stella
- E' usata per ridurre i costi e semplificare la stesura dei canali 
- Ogni nodo ha un'unica scelta di percorso disponibile
- Tutta la complessita'' nella scelta dei percorsi e' demandata al centro stella 
- Usata nelle reti locali, via satellite e radio cellulari

#### Maglia (Mesh)
$$
N-1  \lt C \lt \frac{N(N-1)}{2}
$$
- *Vantaggio* $\to$ tolleranza ai guasti e numero di canali selezionabile a piacere
- *Svantaggio* $\to$ topologia non regolare 
- Instradamento complesso: esiste un elevato numero di percori alternativi 
- E' la piu' usata nelle reti "geografiche" (Internet, telefonia)

#### Anello 

- Puo' essere unidirezionale o bidirezionale 
- $C=\frac{N}{2}$ per l'anello *unidirezionale*
- $C=N$ per l'anello *bidirezionale* 
- E' molto usata in reti locali e metropolitane 
- Esistono uno o due percorsi possibili per ogni coppia di nodi
- In caso di guasto l'anello bidirezionale assicura la sopravvivenza della rete (a capacita' dimezzata): l'anello bidirezionale e' la piu' semplice topologia che consente un instradamento alternativo in caso di guasto

#### Bus 

- $C=N-1$ per il bus attivo (caso particolare di albero)
- $C=1$ per il bus passivo 
- Esiste una sola scelta possibile di percorso tra ogni coppia di nodi 
- Usata (una volta, ormai sempre meno) in reti locali 
- Comunicazioni interne ai computer

Next [[Architetture Protocollari]]
