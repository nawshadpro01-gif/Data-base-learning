import socket
import threading

format = "utf-8"
buffer = 16

port = 5051
device_name = socket.gethostname()
server_ip = socket.gethostbyname(device_name)
server_socket_addr = (server_ip, port)

server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)

server.bind(server_socket_addr)
server.listen()
print(" our server is listening....")


def count_vowels(text):
    vowels = "aeiouAEIOU"
    count = 0
    for ch in text:
        if ch in vowels:
            count += 1
    return count


def handle_client(conn, client_soc_addr):
    print("connected to client", client_soc_addr)
    connected = True
    while connected:
        message_len = conn.recv(buffer).decode(format)
        if message_len:
            message_len = int(message_len)
            message = conn.recv(message_len).decode(format)
            print(f"[{client_soc_addr}] sent ->", message)
            if message == "Terminate":
                connected = False
                print("connection terminated with", client_soc_addr)
                conn.send("Goodbye. Have a niceday".encode(format))
            else:
                vowel_count = count_vowels(message)
                print(f"[{client_soc_addr}] vowel count ->", vowel_count)
                if vowel_count == 0:
                    reply = "Not enough vowels"
                elif vowel_count <= 2:
                    reply = "Enough vowels I guess"
                else:
                    reply = "Too many vowels"
                conn.send(reply.encode(format))
        else:
            connected = False
            print("client disconnected unexpectedly", client_soc_addr)

    conn.close()
    print(f"connection with {client_soc_addr} closed. Active threads: {threading.active_count() - 1}")


while True:
    conn, client_soc_addr = server.accept()
    print("##############")
    print("new connection accepted ->", client_soc_addr)

    client_thread = threading.Thread(target=handle_client, args=(conn, client_soc_addr))
    client_thread.start()
    print("Active connections:", threading.active_count() - 1)