AS = as
LD = ld

ASFLAGS = -g

PROGRAMS = main hello

all: $(PROGRAMS)

clean:
	rm -f $(PROGRAMS) *.o

.SUFFIXES:
.SUFFIXES: .s .o
.s.o:
	$(AS) $(ASFLAGS) -o $@ $<

.o:
	$(LD) -o $@ $<
