
# 📌 Homelab


Questa repository raccoglie la documentazione, l'architettura e gli script di configurazione del mio homelab personale.

L'obiettivo è documentare il lavoro svolto nella realizzazione dell'infrastruttura e automatizzarne l'installazione e la configurazione, semplificando il deployment dei servizi attraverso Docker.


# 🚀 Avvio del progetto

## Prerequisiti

Prima di procedere, assicurarsi di avere installato i seguenti strumenti:

- [Git](https://git-scm.com/) – per clonare la repository.
- [Docker](https://docs.docker.com/engine/install/) – per eseguire i container.
- [Docker Compose](https://docs.docker.com/compose/install/) – per orchestrare i diversi servizi.

## Installazione e configurazione

### 1. Clonazione della repository

```bash
git clone https://github.com/Elia320-neo/homelab.git
cd homelab
```


### 2. Configurazione dei segreti

Il file `.env` non è incluso nella repository (è nel `.gitignore`), quindi va creato a mano. Per il servizio DuckDNS:

```
cd infrastruttura/duckdns
nano .env
```

Aggiungere la riga con il proprio token, che si trova nella dashboard di [duckdns.org](https://www.duckdns.org/):

```
DUCKDNS_TOKEN=inserisci_qui_il_tuo_token
```

Infine, limitare i permessi di lettura del file:

```
chmod 600 .env
```

> ⚠️ Non committare mai il file `.env`: contiene credenziali personali.




### 3. Preparazione dello script di avvio

```bash
chmod +x launch.sh
```

### 3. Avvio dell'infrastruttura

Eseguire lo script:

```bash
./launch.sh
```

Lo script si occupa di avviare progressivamente i diversi componenti dell'infrastruttura, automatizzando il processo di deployment dei servizi.

# 📂 Struttura del progetto

```text
.
├── launch.sh
├── infrastructure/
├── monitoring/
├── storage-backup/
├── tools-media/
└── README.md
```

*La struttura della repository potrà evolversi con l'aggiunta di nuovi servizi e componenti.*

# 🏗️ Architettura

La repository include nella [Wiki](https://github.com/Elia320-neo/homelab/wiki) la documentazione e diagrammi relativi all'architettura dell'homelab, alla topologia di rete e ai servizi implementati.

# 📝 Note

Questo progetto nasce come ambiente personale di sperimentazione, apprendimento e gestione di servizi self-hosted.
