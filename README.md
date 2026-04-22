# ArchRemoteShutdown
"Lightweight PowerShell automation to trigger an instant Arch Linux poweroff using SSH and NOPASSWD sudo rules."

# Fast Arch Linux Shutdown (PowerShell) 🚀

Uno script semplice e veloce in PowerShell per spegnere la tua macchina **Arch Linux** da remoto tramite SSH in meno di 2 secondi.

## 📋 Descrizione
Questo script è progettato per chi lavora su Windows e ha bisogno di spegnere rapidamente una macchina Arch Linux nella stessa rete locale senza dover accedere fisicamente al PC o aprire manualmente un terminale SSH.

## ⚡ Caratteristiche
- **Velocità**: Spegnimento quasi istantaneo utilizzando il comando `poweroff`.
- **Automazione**: Se configurato con chiavi SSH, non richiede password.
- **Feedback Visivo**: Colori in console per confermare lo stato dell'operazione.

## 🛠️ Configurazione (Lato Arch Linux)
Per far sì che lo script funzioni in 2 secondi senza interruzioni, segui questi passaggi sul tuo PC Arch:

1. **Abilita SSH**:
   ```bash
   sudo pacman -S openssh
   sudo systemctl enable --now sshd
   ```

2. **Permessi Sudo (Senza Password)**:
   Per evitare che lo script si blocchi chiedendo la password di root, modifica il file sudoers:
   ```bash
   sudo visudo
   ```
   Aggiungi questa riga alla fine (sostituisci `tuo_utente` con il tuo vero username):
   ```bash
   tuo_utente ALL=(ALL) NOPASSWD: /usr/bin/poweroff
   ```

3. **Chiavi SSH (Consigliato)**:
   Dal terminale Windows, copia la tua chiave pubblica su Arch per evitare il login manuale:
   ```powershell
   ssh-copy-id tuo_utente@indirizzo_ip_arch
   ```

## 🚀 Utilizzo
1. Scarica il file `Stop-ArchRemote.ps1`.
2. Apri il file e modifica le variabili `$IP_ARCH` e `$USER` con i tuoi dati.
3. Esegui lo script:
   ```powershell
   ./Stop-ArchRemote.ps1
   ```

## 📄 Licenza
Distribuito sotto licenza MIT. Vedi `LICENSE` per maggiori dettagli.
