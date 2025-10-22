from scapy.all import *
import random

def generate_noise_packet(src_ip, dst_ip):
    sport = random.randint(1024, 65535)
    dport = random.choice([23, 80, 443, 22, 53])
    seq = random.randint(0, 10000)
    ack = random.randint(0, 10000)
    flags = random.choice(["S", "A", "F", "P", "R", "SA"])

    ip = IP(src=src_ip, dst=dst_ip)
    tcp = TCP(sport=sport, dport=dport, flags=flags, seq=seq, ack=ack)
    payload = Raw(load="".join(random.choices("abcdefghijklmnopqrstuvwxyz0123456789", k=20)).encode())
    return ip/tcp/payload

def generate_telnet_packet(src_ip, dst_ip, message):
    ip = IP(src=src_ip, dst=dst_ip)
    tcp = TCP(sport=12345, dport=23, flags="PA", seq=1000, ack=1001)
    payload = Raw(load=message.encode())
    return ip/tcp/payload

def create_pcap_with_noise(filename, telnet_message):
    src_ip = "192.168.1.100"
    dst_ip = "192.168.1.200"

    packets = []

    # 100 paquets bruit avant
    for _ in range(100):
        packets.append(generate_noise_packet(src_ip, dst_ip))

    # 1 paquet Telnet avec le message au centre
    packets.append(generate_telnet_packet(src_ip, dst_ip, telnet_message))

    # 100 paquets bruit après
    for _ in range(100):
        packets.append(generate_noise_packet(src_ip, dst_ip))

    wrpcap(filename, packets)
    print(f"Fichier pcap cree avec {len(packets)} paquets dans {filename}")

if __name__ == "__main__":
    lore_message = (
        "Mage1: Le royaume est protege par un firewall magique, mais j'ai decele une faille.\n"
        "Mage2: La porte SSH est vulnerable, c'est notre chance d'acquerir les privilèges \"root\".\n"
        "Mage1: Prepare ton sortilege de brute force IUT{Message_en_clair}, je lancerai le script d'exploitation.\n"
        "Mage2: Rendez-vous dans la salle secrete a minuit, ou nous lancerons notre attaque.\n"
        "Mage1: Si nous reussissons, nous serons les maitres absolus du royaume.\n"
        "Mage2: Que la magie soit avec nous pour ce grand jour !\n"
    )

    create_pcap_with_noise("capture_magiciens_root.pcap", lore_message)
