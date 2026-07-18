CC ?= gcc
AR ?= ar

CFLAGS += -std=gnu99 -Wall -Wextra -O0 -g -fPIC
CFLAGS += -I../box3d/include

BOX3D_SRC := $(wildcard ../box3d/src/*.c)
LOCAL_SRC := $(wildcard ./*.c)

BOX3D_OBJ := $(patsubst ../box3d/src/%.c,build/%.o,$(BOX3D_SRC))
LOCAL_OBJ := $(patsubst ./%.c,build/%.o,$(LOCAL_SRC))

OBJ := $(BOX3D_OBJ) $(LOCAL_OBJ)

TARGET := build/libbox3d.a

all: $(TARGET)

$(TARGET): $(OBJ)
	@mkdir -p $(dir $@)
	$(AR) rcs $@ $^

build/%.o: ../box3d/src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

build/%.o: ./%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf build
