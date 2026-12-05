# z/OS only by design: one compiler, one flag set, no Linux build.
.POSIX:
.SUFFIXES:

PROG = cleanup
SRCS = cleanup.c

CC       = ibm-clang
CFLAGS   = -std=c23 -Wall -Wextra -Wshadow -Wstrict-prototypes \
           -Wmissing-prototypes -Wconversion -Wpedantic -O3 -m64 \
           -fzos-le-char-mode=ascii
CPPFLAGS = -D_XOPEN_SOURCE=600 -D_POSIX_C_SOURCE=200809L -D_ALL_SOURCE \
           -D_EXT -D_OPEN_SYS_FILE_EXT=1

all: $(PROG)

$(PROG): $(SRCS)
	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $(SRCS)

check: $(PROG)
	_CEE_RUNOPTS='HEAPCHK(ON)' ./$(PROG) --self-test

format:
	clang-format -i $(SRCS)

tidy:
	clang-tidy $(SRCS) -- $(CPPFLAGS) $(CFLAGS)

clean:
	rm -f $(PROG) $(PROG)-* *.o

.PHONY: all check format tidy clean

