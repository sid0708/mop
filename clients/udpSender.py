import socket

UDP_IP = "10.1.96.6"
UDP_PORT = 30660 
MESSAGE = b"Hello, World! From outside via UDP"
   
print("UDP target IP: %s" % UDP_IP)
print("UDP target port: %s" % UDP_PORT)
print("message: %s" % MESSAGE)
  
sock = socket.socket(socket.AF_INET, # Internet
                     socket.SOCK_DGRAM) # UDP
sock.sendto(MESSAGE, (UDP_IP, UDP_PORT))
