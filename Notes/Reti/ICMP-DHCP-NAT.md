- IP e' un protocollo all'osso, essenziale ed efficiente per fare instradamento, inoltro e consegna dei pacchetti, ma non include altre funzionalita' molto utili 
- Esistono molti protocolli di supporto 

## ICMP 

- *Internet Control Message Protocol*
- protocollo di segnalazione, non trasporta in genere informazioni di utente 
- veicola messaggi di errore e messaggi relativi al funzionamento e allo stato della rete 
- IP e ICMP sono interdipendenti 
	- IP dipende da ICMP per la gestione degli errori 
	- ICMP usa un datagramma IP per veicolare i messaggi 
- ICMP non usa protocolli di livello trasporto, fa parte del livello rete 

#### Alcuni messaggi ICMP 

- *echo reply* $\to$ verifica disponibilita' di un'interfaccia
- *dest unreachable* $\to$ indirizzo o subnet o porta irraggiungibile 
- *redirect*
- *echo(request)* 
- *router discovery*
- *time exceeded*
- *parameter problem* 

### Formato e incapsulamento 

- ICMP e' incapsulato direttamente in IP usando il campo protocol=1 
- I messaggi ICMP sono in genere di pochi byte, quindi stanno in un unico datagramma, alcuni comandi consentono di aumentare le dimensioni dei messaggi per fare prove specifiche
- I datagrammi che contengono ICMP sono trattati come tutti gli altri 
- Unica eccezione se un messaggio di errore di ICMP causa un errore, allora non viene inviato alcun ulteriore messaggio 
- *ping* $\to$ echo request + echo reply 
- *traceroute* $\to$ mittente invia pacchetti IP con TTL a scelta 
	- i pacchetti possono essere il messaggio ICMP o anche normali datagrammi 
	- $TTL=1$ primo router decremena TTL che arriva a 0, quindi il pacchetto viene scartato e il router manda un messaggio ICMP time exceeded 
	- $TTL=2$ primo router decrementa e inoltra, ... 
- posso costruire l'intero percorso sorgente-destinazione (non viceversa)

## DHCP 

- *Dynamic Host Configuration Protocol*
- Una volta che un nodo e' acceso, il sistema operativo funziona e ho inizializzato il software di rete, i livelli 1 e 2 hanno i loro protocolli specifici, che dipendono dalla tecnologia, il livello IP
- Il server DHCP puo' fornire tutti i parametri necessari, ma il client non conosce l'indirizzo del server e non puo' formare un pacchetto IP corretto, il client su questa rete ha bisogno di un indirizzo e tutti gli altri parametri 

##### Funzionamento 

- il protocollo DHCP, contrariamente a ICMP, non viene incapsulato direttamente in IP, ma si appoggia su UDP $\to$ livello applicativo, non rete, ma serve comunque il livello IP 
- Quando un computer si collega fisicamente a una nuova rete
	- il client DHCP invia un messaggio Discovery in bc 
	- il server DHCP risponde con un messaggio di offer con i parametri che puo' assegnare al client e anche altre informazioni accessorie 
	- il client sceglie l'offerta migliore e risponde con un messaggio con un messaggio di request che di fatto conferma la richiesta dei parametri offerti 
	- il server selezionato risponde con una confirm che chiude la transazione 
- Con DHCP si possono assegnare sia indirizzi IP pubblici che privati 
- un DHCP server ha a disposizione un pool di indirizzi, che possono anche essere di molte subnet diverse 
- Un server DHCP puo' fornire due tipi di indirizzi 
	- permanenti $\to$ router e server 
	- dinamici $\to$ con lease limitato agli host, quando scade, il server riceve una richiesta di rinnovo
- gli indirizzi dinamici vengono riassegnati ad altri quanto il lease scade, ma in genere dopo un tempo di guardia configurato 
- Il rinnovo del lease avviene con uno scambio diretto non in broadcast 
- il server puo' accettare il rinnovo e/o rinnovarlo con un lease time diverso 

## NAT 

- *Network Address Translation*
- NON e' una funzione del livello rete, ma coinvolge anche il livello trasporto 
- l'uso normale del NAT prevede che la sessione di comunicazione sia iniziata con host IP privato 
- per rendere il NAT bidirezionale o rendo il binding statico oppure uso un servizio esterno che consente di scoprire il binding degli indirizzi sul NAT e sfruttarlo 

##### Funzionamento 

- associo un indirizzo pubblico ad un indirizzo privato su richiesta 
- la richiesta deve essere implicita per funzionare in modo trasparente 
- il livello di riuso degli indirizzi e' molto limitato 
- al limite se tutti gli host con IP privati sono sempre attivi non ho riuso 
- il rilascio e riuso di un indirizzo e' critico perche' non si puo' sapere quando un host esterno smette di rispondere
- si uniscono le info del livello rete a quelle del livello trasporto 
- Sia in TCP che in UDP i campi source port e dest port identificano le interfacce tra il livello trasporto e una specifica istanza di un protocollo applicativo 
- la porta sorgente del client invece e' in genere scelta a caso e cambiata a ogni nuova connessione logica per TCP che per UDP 
- quintupla *<SIP, DIP, Prot, SPort, DPort>*
- Un NAT e' stateful, mentre un router IP e' stateless (datagram)

Next [[IPv6]]