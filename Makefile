# Nyanpi (Compile, MSX2) - desensamblado
#
# Un disco de 720 KB con dos cosas: Nyanpi, que no usa ficheros (el sistema, DMSYS, pide modulos de 32 sectores), y tres juegos de la serie Sum, que son
# ficheros de MSX-DOS: programas en BASIC (src/*.bas) con codigo maquina. Cada trozo de programa (tools/modulos.py) va en su listado, con la direccion en
# la que se ejecuta. Lo demas esta en src/datos.txt, tramo a tramo. El disco no se distribuye: hace falta en la raiz, con este nombre.

DISCOS  = nyanpi.dsk
SRC     = src
WORK    = work
PYIMG  ?= C:/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
TROZOS := $(shell python3 -c "import sys; sys.path.insert(0,'tools'); import modulos; print(' '.join(modulos.MOD))" 2>/dev/null)
export WORK
export PYTHONUTF8 = 1

all: listado verify sanity

$(DISCOS):
	@echo "Falta $@, y este repositorio NO lo distribuye: Nyanpi (Compile) para MSX2, un disco de 737280 bytes."
	@echo "El sha256 esta en tools/rehace_dsk.py."
	@false

trace: $(DISCOS)
	@mkdir -p $(WORK)
	python3 tools/modulos.py

listado: trace
	@for m in $(TROZOS); do \
	  python3 tools/mkasm.py $(WORK)/$$m.bin `python3 tools/modulos.py org $$m` $(WORK)/$$m.trace.json $(SRC)/$$m.notes $(WORK)/msx.sym \
	        $(SRC)/$$m.asm "`python3 tools/modulos.py titulo $$m`" || exit 1; \
	done

verify: trace
	@for m in $(TROZOS); do \
	  sh tools/verify_build.sh $(SRC)/$$m.asm $(WORK)/$$m.bin `python3 tools/modulos.py org $$m` $(WORK)/$$m.out.bin > $(WORK)/verify_$$m.txt || { cat $(WORK)/verify_$$m.txt; exit 1; }; \
	done
	@echo "los $(words $(TROZOS)) trozos reensamblan a sus bytes"
	@python3 tools/basico.py comprueba
	@python3 tools/rehace_dsk.py

# Lo que el reensamblado NO puede cazar: que unos datos se lean como programa, o que quede un byte sin explicar.
sanity: trace
	@python3 tools/comprueba.py
	@python3 tools/plano.py

densidad:
	@for m in $(TROZOS); do echo "-- $$m"; python3 tools/densidad.py $(SRC)/$$m.asm | tail -2; done

web:
	$(PYIMG) tools/jekyll.py docs
	$(PYIMG) tools/make_web.py docs/imagenes docs/index.html en
	$(PYIMG) tools/make_web.py docs/imagenes docs/es/index.html es
	@mkdir -p $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	$(PYIMG) tools/check_enlaces.py $(WORK)/_site

# Los de listado y web no necesitan nada; los del juego, la BIOS, la SUB-ROM y la ROM de disco de un MSX2 (MSX2_ROMS)
test:
	python3 -m unittest tests.test_listado tests.test_web
	$(PYIMG) -m unittest tests.test_juego

.PHONY: all trace listado verify sanity densidad web test
