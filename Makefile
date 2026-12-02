
.PHONY: all clean hpkg

all:
	$(MAKE) -C sources

clean:
	$(MAKE) -C sources clean

hpkg:
	$(MAKE) -C sources hpkg
