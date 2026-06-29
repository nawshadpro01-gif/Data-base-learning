import socket

port = 5051
device_name = socket.gethostname()
server_ip = socket.gethostbyname(device_name)
server_socket_addr = (server_ip, port)

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

client.connect(server_socket_addr)

format = "utf-8"
buffer = 16


def sending_message(message):
    message = message.encode(format)  # "hello"
    message_len = len(message)  # 11
    message_len = str(message_len).encode(format)  # "11"
    message_len += b" " * (buffer - len(message_len))  # "11              "

    client.send(message_len)
    client.send(message)

    sent_from_server = client.recv(2048).decode(format)
    print("Recived from the Server -->", sent_from_server)


# Task 4: ask the user how many hours they worked, send it to the server
hours_worked = input("Enter hours worked: ")
sending_message(hours_worked)
sending_message("Terminate")