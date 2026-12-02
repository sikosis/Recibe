## BeOS Generic Makefile v2.3 ##

## Fill in this file to specify the project being created, and the referenced
## makefile-engine will do all of the hard work for you.  This handles both
## Intel and PowerPC builds of the BeOS and Haiku.

## Application Specific Settings ---------------------------------------------

# specify the name of the binary
NAME=Recibe

# specify the type of binary
#	APP:	Application
#	SHARED:	Shared library or add-on
#	STATIC:	Static library archive
#	DRIVER: Kernel Driver
TYPE=APP

#	add support for new Pe and Eddie features
#	to fill in generic makefile

#%{
# @src->@

#	specify the source files to use
#	full paths or paths relative to the makefile can be included
# 	all files, regardless of directory, will have their object
#	files created in the common object directory.
#	Note that this means this makefile will not work correctly
#	if two source files with the same name (source.c or source.cpp)
#	are included from different directories.  Also note that spaces
#	in folder names do not work well with this makefile.
SRCS=AboutWindow.cpp AddCatWindow.cpp AutoTextControl.cpp \
	CatBrowser.cpp ChefView.cpp ChefWindow.cpp \
	DelCatWindow.cpp FindWindow.cpp RecatWindow.cpp Recibe.cpp \
	RecipeEditor.cpp RecipeFuncs.cpp SplitterView.cpp TextFile.cpp

#	specify the resource definition files to use
#	full path or a relative path to the resource file can be used.
RDEFS=Recibe.rdef

#	specify the resource files to use.
#	full path or a relative path to the resource file can be used.
#	both RDEFS and RSRCS can be defined in the same makefile.
RSRCS=

# @<-src@
#%}

#	end support for Pe and Eddie

#	specify additional libraries to link against
#	there are two acceptable forms of library specifications
#	-	if your library follows the naming pattern of:
#		libXXX.so or libXXX.a you can simply specify XXX
#		library: libbe.so entry: be
#
#	- 	if your library does not follow the standard library
#		naming scheme you need to specify the path to the library
#		and it's name
#		library: my_lib.a entry: my_lib.a or path/my_lib.a
LIBS=be stdc++ tracker translation

#	specify additional paths to directories following the standard
#	libXXX.so or libXXX.a naming scheme.  You can specify full paths
#	or paths relative to the makefile.  The paths included may not
#	be recursive, so include all of the paths where libraries can
#	be found.  Directories where source files are found are
#	automatically included.
LIBPATHS=

#	additional paths to look for system headers
#	thes use the form: #include <header>
#	source file directories are NOT auto-included here
SYSTEM_INCLUDE_PATHS =

#	additional paths to look for local headers
#	thes use the form: #include "header"
#	source file directories are automatically included
LOCAL_INCLUDE_PATHS =

#	specify the level of optimization that you desire
#	NONE, SOME, FULL
OPTIMIZE=

#	specify any preprocessor symbols to be defined.  The symbols will not
#	have their values set automatically; you must supply the value (if any)
#	to use.  For example, setting DEFINES to "DEBUG=1" will cause the
#	compiler option "-DDEBUG=1" to be used.  Setting DEFINES to "DEBUG"
#	would pass "-DDEBUG" on the compiler's command line.
DEFINES=

#	specify special warning levels
#	if unspecified default warnings will be used
#	NONE = supress all warnings
#	ALL = enable all warnings
WARNINGS =

#	specify whether image symbols will be created
#	so that stack crawls in the debugger are meaningful
#	if TRUE symbols will be created
SYMBOLS =

#	specify debug settings
#	if TRUE will allow application to be run from a source-level
#	debugger.  Note that this will disable all optimzation.
DEBUGGER =

#	specify additional compiler flags for all files
COMPILER_FLAGS =

#	specify additional linker flags
LINKER_FLAGS =

#	specify the version of this particular item
#	(for example, -app 3 4 0 d 0 -short 340 -long "340 "`echo -n -e '\302\251'`"1999 GNU GPL")
#	This may also be specified in a resource.
APP_VERSION =

#	(for TYPE == DRIVER only) Specify desired location of driver in the /dev
#	hierarchy. Used by the driverinstall rule. E.g., DRIVER_PATH = video/usb will
#	instruct the driverinstall rule to place a symlink to your driver's binary in
#	~/add-ons/kernel/drivers/dev/video/usb, so that your driver will appear at
#	/dev/video/usb when loaded. Default is "misc".
DRIVER_PATH =

## include the makefile-engine
include $(BUILDHOME)/etc/makefile-engine

# Build an installable Haiku package while preserving the executable's
# resources and filesystem attributes. Recibe's version convention renders
# app_version 1/2/6 as 1.26, matching the About window.
PACKAGE_VERSION ?= $(shell awk '/^[[:space:]]*major[[:space:]]*=/ { gsub(/,/, "", $$3); major = $$3 } /^[[:space:]]*middle[[:space:]]*=/ { gsub(/,/, "", $$3); middle = $$3 } /^[[:space:]]*minor[[:space:]]*=/ { gsub(/,/, "", $$3); minor = $$3 } END { if (major != "" && middle != "" && minor != "") printf "%s.%s%s", major, middle, minor }' Recibe.rdef)
PACKAGE_REVISION ?= 1
PACKAGE_ARCH ?= $(shell getarch)
HPKG_OUTPUT_DIR ?= $(abspath ../dist)

.PHONY: hpkg
hpkg: $(TARGET) ../packaging/PackageInfo.in LICENSE
	@set -eu; \
	command -v package >/dev/null 2>&1 || { echo "Haiku's package command was not found." >&2; exit 1; }; \
	test -n "$(PACKAGE_VERSION)" || { echo "Cannot read the Recibe version from Recibe.rdef." >&2; exit 1; }; \
	test -n "$(PACKAGE_ARCH)" || { echo "Cannot determine the package architecture with getarch." >&2; exit 1; }; \
	case "$(PACKAGE_REVISION)" in \
		''|0*|*[!0-9]*) echo "PACKAGE_REVISION must be a positive integer." >&2; exit 1 ;; \
	esac; \
	mkdir -p "$(HPKG_OUTPUT_DIR)"; \
	package_name="recibe-$(PACKAGE_VERSION)-$(PACKAGE_REVISION)-$(PACKAGE_ARCH).hpkg"; \
	output="$(HPKG_OUTPUT_DIR)/$$package_name"; \
	if [ -e "$$output" ]; then \
		echo "Package already exists: $$output. Set PACKAGE_REVISION to a new revision." >&2; \
		exit 1; \
	fi; \
	stage=$$(mktemp -d "$${TMPDIR:-/tmp}/recibe-package.XXXXXX"); \
	trap 'result=$$?; rm -rf "$$stage"; exit $$result' EXIT; \
	trap 'exit 1' HUP INT TERM; \
	root="$$stage/root"; \
	mkdir -p "$$root/apps" "$$root/data/deskbar/menu/Applications" "$$root/data/licenses"; \
	copyattr --data -- "$(TARGET)" "$$root/apps/Recibe"; \
	mimeset -f "$$root/apps/Recibe"; \
	ln -s ../../../../apps/Recibe "$$root/data/deskbar/menu/Applications/Recibe"; \
	cp LICENSE "$$root/data/licenses/MIT"; \
	sed -e 's/@VERSION@/$(PACKAGE_VERSION)/g' \
		-e 's/@REVISION@/$(PACKAGE_REVISION)/g' \
		-e 's/@ARCH@/$(PACKAGE_ARCH)/g' \
		../packaging/PackageInfo.in > "$$root/.PackageInfo"; \
	package create -C "$$root" "$$stage/$$package_name"; \
	mv "$$stage/$$package_name" "$$output"; \
	test -f "$$output"; \
	echo "Created $$output"
	@[ -f "/boot/home/config/non-packaged/bin/umami" ] && /boot/home/config/non-packaged/bin/umami publish $(PACKAGE_FILE)

