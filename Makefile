AS := as
LD := ld

BUILD := build

SERVER_TARGET := $(BUILD)/server/server
CLIENT_TARGET := $(BUILD)/client/client

SERVER_SRCS := $(wildcard server/*.s) $(wildcard common/*.s)
SERVER_OBJS := $(patsubst %.s,$(BUILD)/%.o,$(SERVER_SRCS))

CLIENT_SRCS := $(wildcard client/*.s) $(wildcard common/*.s)
CLIENT_OBJS := $(patsubst %.s,$(BUILD)/%.o,$(CLIENT_SRCS))

.PHONY: all run_server run_client clean

all: $(SERVER_TARGET) $(CLIENT_TARGET)

$(SERVER_TARGET): $(SERVER_OBJS)
	@mkdir -p $(dir $@)
	$(LD) -o $@ $(SERVER_OBJS)

$(CLIENT_TARGET): $(CLIENT_OBJS)
	@mkdir -p $(dir $@)
	$(LD) -o $@ $(CLIENT_OBJS)

$(BUILD)/%.o: %.s
	@mkdir -p $(dir $@)
	$(AS) -g -o $@ $<

run_server:
	./build/server/server

run_client:
	./build/client/client

clean:
	rm -rf $(BUILD)
