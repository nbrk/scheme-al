ALBR = libscheme_allegro5_bridge.so
ALNKBR = libscheme_allegro5_nk_bridge.so
NKBR = libscheme_nuklear_bridge.so

# Flags
CFLAGS += -fPIC -shared -Wno-unused-function 
#CFLAGS += -L/usr/pkg/lib -I/usr/pkg/include -Wl,-rpath=/usr/pkg/lib # NetBSD-specific

ALBRSRC = scheme_allegro5_bridge.c
NKBRSRC = scheme_nuklear_bridge.c
ALNKBRSRC = scheme_allegro5_nk_bridge.c
#OBJ = $(SRC:.c=.o)

LIBS = -lallegro -lallegro_main -lallegro_image -lallegro_font \
	-lallegro_ttf -lallegro_primitives -lm 

all: clean $(ALBR) $(NKBR) $(ALNKBR)

clean:
	rm -f $(ALBR) $(ALNKBR) $(NKBR)

$(ALBR):
	$(CC) $(ALBRSRC) $(CFLAGS) -o $(ALBR) $(LIBS)
$(NKBR):
	$(CC) $(NKBRSRC) $(CFLAGS) -o $(NKBR) 
$(ALNKBR):
	$(CC) $(ALNKBRSRC) $(CFLAGS) -o $(ALNKBR) $(LIBS) $(NKBR)
