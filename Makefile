#ALLEGRO_MODULES = allegro-5 allegro_audio-5 allegro_acodec-5 allegro_dialog-5 allegro_font-5 allegro_image-5 allegro_primitives-5
#CFLAGS = $$(pkg-config --cflags $(ALLEGRO_MODULES)) -Wall -I./allegro5/include
#LIBS = -lm $$(pkg-config --libs $(ALLEGRO_MODULES)) -L./allegro5/lib
CFLAGS:= -Wall -Wextra -Wno-unused -Wno-switch -Wno-unused-parameter 
CFLAGS+= -Wno-missing-field-initializers -Wno-format-zero-length
CFLAGS+= -pipe -funsigned-char -std=c99 -O2 
LDFLAGS:=
CFLAGS+= -I./allegro5/include
LDFLAGS+= -L./allegro5/lib 

LDFLAGS+= -lallegro_main-static -lallegro_image-static -lallegro_primitives-static -lallegro_color-static -lallegro-static  -lallegro_font-static -lallegro_dialog-static -lallegro_audio-static -lallegro_acodec-static
LDFLAGS+= -lpng -lwebp -ljpeg -lFLAC -lvorbisfile -lvorbis -logg -lopusfile -lopus

FRAMEWORKS= -framework Cocoa \
			-framework QuartzCore \
			-framework OpenGL \
			-framework AudioToolbox \
			-framework IOKit \
			-framework OpenAL \
			-framework CoreAudio \
			-framework UniformTypeIdentifiers \
			-framework Carbon
LDFLAGS+= $(FRAMEWORKS)

HEADERS = $(shell find src/ -name '*.h')
OBJECTS = $(shell find src/ -name '*.c' | sed -e 's/\.c$$/.o/g')

.PHONY: all clean

all: bin/libcirc

clean:
	rm -f bin/libcirc src/*.o

bin/libcirc: $(OBJECTS)
	gcc $(CFLAGS) -o $@ $? $(LDFLAGS)

%.o: %.c $(HEADERS)
	gcc $(CFLAGS) -c -o $@ $<
