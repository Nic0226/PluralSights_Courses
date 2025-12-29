# try to change pi

pi = 3.14159

def change_pi(pi):
    pi = 2.711828

print(pi)
change_pi(pi)
print(pi)

# you can but use 'global'

pi = 3.14159

def change_pi(*args, **kwargs):
    global pi
    pi = 2.711828

print(pi)
change_pi(pi)
print(pi)