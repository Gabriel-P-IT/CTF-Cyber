#!/usr/bin/env python3
# send_flag.py

import socket
import time

TARGET_IP = "10.0.0.60"
TARGET_PORT = 4343
FLAG = "CTF{M4g1c_N3tw0rk_C0nn3ct10n_2024}"

message = f"""
==========================================
  🏆 FÉLICITATIONS, APPRENTI SORCIER ! 🏆
==========================================

Tu as réussi à établir la connexion magique !

Voici le FLAG final :

    {FLAG}

==========================================
"""

print(f"[*] Envoi du FLAG vers {TARGET_IP}:{TARGET_PORT}")
print("[*] Appuyez sur Ctrl+C pour arrêter")

while True:
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(3)
        sock.connect((TARGET_IP, TARGET_PORT))
        sock.sendall(message.encode())
        sock.close()
        print(f"[+] FLAG envoyé avec succès à {time.strftime('%H:%M:%S')}")
    except Exception as e:
        print(f"[-] Connexion échouée: {e}")
    
    time.sleep(5)
