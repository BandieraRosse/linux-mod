obj-m += hello.o

KDIR := /lib/modules/$(shell uname -r)/build
PWD := $(shell pwd)
BUILD_DIR := $(PWD)/build

# use Makefile of linux kernel to build module
all: $(BUILD_DIR)/Kbuild
	$(MAKE) -C $(KDIR) M=$(BUILD_DIR) src=$(PWD) modules

# Create build directory and Kbuild file. Kbuild file indicates src file
$(BUILD_DIR)/Kbuild:
	mkdir -p $(BUILD_DIR)
	echo "obj-m += hello.o" > $@

clean:
	$(MAKE) -C $(KDIR) M=$(BUILD_DIR) clean
	rm $(BUILD_DIR)/Kbuild