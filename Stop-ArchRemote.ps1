<#
.SYNOPSIS
    Spegne Arch Linux da remoto tramite SSH.
.DESCRIPTION
    Invia il comando 'poweroff' a una macchina Arch Linux.
    Richiede SSH configurato e chiavi pubbliche per un accesso senza password.
#>

$IP_ARCH = "192.168.1.XX" # Inserisci l'IP del tuo PC Arch
$USER = "tuo_utente"

Write-Host "Invio comando di spegnimento a Arch Linux ($IP_ARCH)..." -ForegroundColor Cyan

try {
    # -t forza l'allocazione di un terminale, sudo poweroff spegne istantaneamente
    ssh -t "$USER@$IP_ARCH" "sudo /usr/bin/poweroff"
    Write-Host "Comando inviato con successo!" -ForegroundColor Green
} catch {
    Write-Error "Impossibile raggiungere Arch Linux. Verifica la connessione SSH."
}
