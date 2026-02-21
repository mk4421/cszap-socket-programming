# NOTE: https://docs.redhat.com/ja/documentation/red_hat_enterprise_linux/7/html/developer_guide/managing-more-code-make_make-exampleを参照した
CC=gcc
CFLAGS=-c -Wall
CLIENT_SOURCE=client.c
SERVER_SOURCE=server.c
CLIENT_OBJ=$(CLIENT_SOURCE:.c=.o)
SERVER_OBJ=$(SERVER_SOURCE:.c=.o)
CLIENT_EXE=client
SERVER_EXE=server

all: $(CLIENT_EXE) $(SERVER_EXE)

$(CLIENT_EXE): $(CLIENT_OBJ)
	$(CC) $(CLIENT_OBJ) -o $@

$(SERVER_EXE): $(SERVER_OBJ)
	$(CC) $(SERVER_OBJ) -o $@

%.o: %.c
	$(CC) $(CFLAGS) $< -o $@

clean:
	rm -rf $(CLIENT_OBJ) $(SERVER_OBJ) $(CLIENT_EXE) $(SERVER_EXE)