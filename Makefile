BUILD_DIR = bin

CC = gcc
CFLAGS = -I./ -O3 $(shell pkg-config --cflags freetype2 sdl2)
LDFLAGS = -llvgl -llvgl_thorvg -lstdc++ $(shell pkg-config --libs freetype2 sdl2) -lm -lpthread

SRCS = pfd.c
OBJS = $(SRCS:.c=.o)

TARGET = $(BUILD_DIR)/pfd_sim

all: $(TARGET)

$(TARGET): $(OBJS)
	@mkdir -p $(BUILD_DIR)
	$(CC) -o $@ $^ $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all run clean
