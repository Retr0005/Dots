*IP e' un protocollo a commutazione di pacchetto*
- tutti i pacchetti contengono l'indirizzo della sorgente e della destinazione 
*Per inoltrare i pacchetti si usa uno spazio di indirizzamento su 32 bit (IPv4)*
- scritti normalmente (non nei pacchetti) in notazione "dotted decimal"

###### Pacchetti, indirizzi e reti 

- La rete e' organizzata in sottoreti interconnesse da router 
- Una subnet e' identificata da un gruppo di indirizzi nella forma x.y.z.w/N, $N\to$ numero totale di indirizzi della subnet ($2^{(32-N)}$) 

### Prospettiva globale 

- trasporto dei pacchetti da sorgente a destinazione 
- alla sorgente i pacchetti incapsulano segmenti che contengono dati di applicazioni 
- i pacchetti sono incapsulati in trame $L 2$ e trasmessi 
- *I pacchetti di rete sono in tutti gli host e i router*
- un router deve esaminare l'intestazione di tutti i pacchetti che lo attraversano 
- al ricevitore i segmenti sono estratti dai pacchetti e consegnati al livello trasporto che poi consegna i dati al livello applicativo e infine alle applicazioni 

##### Funzioni fondamentali 

- Instradamento (routing) $\to$ Complementi 
	- trovare il percorso dalla sorgente alla destinazione 
	- [[Algoritmi di Routing]] 
		- simile a pianificare un viaggio 
- Inoltro (forwarding)
	- funzione che esegue il trasporto dei pacchetti dagli ingressi alle uscite dei router 
- Entrambe richiedono uno spazio di indirizzamento appropriato

- Due funzioni fondamentali 
	- Eseguire i protocolli e algoritmi di instradamento (RIP, OSPF, BGP)
	- Inoltrare i datagrammi (pacchetti) dagli ingressi alle uscite 

#### Datagram IP 

- TCP/IP usa il termine *IP datagram* per identificare un pacchetto di livello rete 
- Ciascun datagram e' composto da un'intestazione (header)
	- da 20 a 60 bytes che contengono le info essenziali per l'instradamento dei pacchetti e la consegna 
- seguita dai dati trasportati (payload)
	- la dimensione dei payload non e' fissa 
	- la dimensione di trasporto e' determinata dall'applicazione, dal protocollo di trasporto e dal protocollo di trasporto e dal tipo di collegamento 
	- c'e' una dimensione massima di 64kB e una minima dimensione massima richiesta di 536 byte 
- L'header contiene informazioni utili per l'instradamento del datagramma: 
	- l'indirizzo della sorgente 
	- l'indirizzo della destinazione 
	- il tipo di protocollo che ha generato i dati 
	- ... 
- Gli indirizzi sono di IP (gli indirizzi MAC sono esterni al datagram)
- I campi sono di dimensione fissa per efficienza di manipolazione

### MTU e frammentazione 

- Le tecnologie usate sotto IP specificano una dimensione massima del loro payload e quindi del datagramma IP 
	- questo limite si chiama Maximum Transmission Unit (MTU)
- Se un datagram e' $\gt$ MTU $\implies$ problema 
- localmente e' facile sapere la MTU dall'interfaccia di rete 
- in una rete eterogenea bisogna frammentare oppure avere un sistema per calcolare la MTU minima 
- ciascun frammento e' a sua volta un datagramma 

## Struttura e uso indirizzi IPv4 

- lo spazio di indirizzamento e' un componente critico di tutte le reti e i protocolli 
- tutti gli host e i router devono usare uno schema di indirizzamento *uniforme*
- gli indirizzi unicast, che identificano una specifica interfaccia devono essere *unici* 
- esistono due spazi di indirizzamento specificati da IETF/IANA (Internet Assigned Number Authority) 
	- IPv4 $\to$ indirizzi a 32 bit 
	- IPv6 $\to$ indirizzi a 128 bit 
- IPv4 e IPv6 coesistono sulla stessa infrastruttura fisica, ma non sono interoperabili
- Gli indirizzi IP sono assegnati via software 
- Ciascuna interfaccia di rete deve avere un indirizzo IP univoco 
- Ciascun datagramma IP deve sempre avere assegnati correttamente 
	- IP sorgente 
	- IP destinatario 
- I router usano solamente l'indirizzo di destinazione per svolgere le funzioni di instradamento e inoltro 

## Indirizzi pubblici e privati 

- Non tutti gli indirizzi IP Unicast validi sono uguali 
- Alcuni indizzi sono stati definiti privati e non sono instradabili in Internet 
- Un host con indirizzo IP privato ha bisogno di un apparato che traduca opportunamente i suoi pacchetti per accedere a Internet 
- NAT $\to$ mappa la 5-upla che identifica un flusso su un'altra 5-upla con indirizzo pubblico, lavora a livello L3/4 spesso associato a un firewall 
- Un indirizzo *privato* puo' essere riutilizzato in molti posti diversi 
- All'interno di una stessa rete devono essere unici e possono essere instradati fino a un border router che invece impedisce di andare verso internet 
- oppure un dispositivo NAT fa da tramite verso Internet traducendo l'indirizzo privato in uno pubblico 
- normalmente sono assegnati in modo automatico e dinamico 
- non c'e' una reale differenza tra i tre gruppi di indirizzi, ma in genere i router domestici usano una subnet 192.168.x.y/24, mentre in reti aziendali instradate si usano 10.x.y.z/30-16

##### Indirizzi speciali 

- Gli indirizzi non unicast non sono mai assegnati a un'interfaccia come identificativo, anche se l'interfaccia puo' ricevere pacchetti con questi indirizzi 
	- network address
	- directed broadcast address 
	- limited broadcast address 
	- this computer address 
	- loopback address 
	- multicast address 

Next [[ICMP-DHCP-NAT]]