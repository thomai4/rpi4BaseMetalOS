SRCDIR = src
OUTPUTDIR = build
CFILES = $(wildcard $(SRCDIR)/*.c)
OFILES = $(patsubst $(SRCDIR)/%.c,$(OUTPUTDIR)/%.o,$(CFILES))
GCCFLAGS = -Wall -O2 -ffreestanding -nostdinc -nostdlib -nostartfiles
GCCPATH = C:/Program Files (x86)/Arm/GNU Toolchain mingw-w64-i686-aarch64-none-elf/bin
CC = "$(GCCPATH)/aarch64-none-elf-gcc"
LD = "$(GCCPATH)/aarch64-none-elf-ld"
OBJCOPY = "$(GCCPATH)/aarch64-none-elf-objcopy"

all: clean $(OUTPUTDIR)/kernel8.img

kernel8.img: $(OUTPUTDIR)/kernel8.img


$(OUTPUTDIR):
	mkdir -p $(OUTPUTDIR)

$(OUTPUTDIR)/boot.o: $(SRCDIR)/boot.S | $(OUTPUTDIR)
	$(CC) $(GCCFLAGS) -c $< -o $@

$(OUTPUTDIR)/%.o: $(SRCDIR)/%.c | $(OUTPUTDIR)
	$(CC) $(GCCFLAGS) -c $< -o $@

$(OUTPUTDIR)/kernel8.elf: $(OUTPUTDIR)/boot.o $(OFILES) $(SRCDIR)/link.ld | $(OUTPUTDIR)
	$(LD) -nostdlib $(OUTPUTDIR)/boot.o $(OFILES) -T $(SRCDIR)/link.ld -o $@

$(OUTPUTDIR)/kernel8.img: $(OUTPUTDIR)/kernel8.elf | $(OUTPUTDIR)
	$(OBJCOPY) -O binary $< $@

clean:
	/bin/rm -rf $(OUTPUTDIR) > /dev/null 2> /dev/null || true