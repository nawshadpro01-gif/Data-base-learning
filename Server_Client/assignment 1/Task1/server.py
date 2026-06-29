import socket

format = "utf-8"
buffer = 16

port = 5051
device_name = socket.gethostname()
server_ip = socket.gethostbyname(device_name)
server_socket_addr = (server_ip,port)

server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

server.bind(server_socket_addr)
server.listen()
print(" our server is listening....")



while True:
    conn, client_soc_addr = server.accept()
    print("##############")
    print("connected to client", client_soc_addr)
    connected =True
    while connected:
        message_len = conn.recv(buffer).decode(format)
        print("sent from client _> Upcomming length", message_len)
        if message_len:
            message_len = int(message_len)
            message = conn.recv(message_len).decode(format)
            print("sent from client ->", message)
            if message =="Terminate":
                connected = False
                print("connection terminated with", client_soc_addr)
                conn.send("Goodbye. Have a niceday".encode(format))
            else:
                conn.send("Message recived Successfully".encode(format))

    conn.close()  