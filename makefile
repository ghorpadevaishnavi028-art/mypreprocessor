
CC = gcc
CFLAGS = -Wall -Wextra

TARGET = mypreprocessor

OBJECTS = main.o remove.o header_include.o macro.o

$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) $(OBJECTS) -o $(TARGET)

main.o: main.c header.h
	$(CC) $(CFLAGS) -c main.c

remove.o: remove.c header.h
	$(CC) $(CFLAGS) -c remove.c

header_include.o: header_include.c header.h
	$(CC) $(CFLAGS) -c header_include.c

macro.o: macro.c header.h
	$(CC) $(CFLAGS) -c macro.c

clean:
	del /Q *.o mypreprocessor.exe 2>NUL