From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 1/4] nosy module: use 2.6 build system
Message-ID: <20040924191926.GO4273@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca> <41473128.4030305@bitplanet.net> <20040914180906.GU25801@conscoop.ottawa.on.ca> <414750DA.7010505@bitplanet.net> <20040924191634.GN4273@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040924191634.GN4273@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 24 12:20:18 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H??gsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

This patch modifies the nosy Makefile to use the 2.6 build system.  The
svn Makefile still does not work for me.  It relies on the existance
of $(kdir)/vmlinux among other things.  Also added an install target.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: nosy.svn/Makefile
===================================================================
--- nosy.svn.orig/Makefile	2004-09-22 12:30:43.826751872 -0400
+++ nosy.svn/Makefile	2004-09-22 12:35:27.021699696 -0400
@@ -2,14 +2,17 @@ version = 0.2
 
 CC = gcc
 
-kdir = /lib/modules/$(shell uname -r)/build
+MODULESROOT := /lib/modules/$(shell uname -r)
+kdir := $(MODULESROOT)/build
 
 dist-files = Makefile dump.c list.h nosy-user.h nosy.c nosy.h
 
 all : nosy-2.6 dump
 
 nosy-2.4 : nosy.o
-nosy-2.6 : nosy.ko
+
+nosy-2.6 : nosy.c
+	$(MAKE) -C $(kdir) SUBDIRS=$(PWD) modules
 
 MODULE_CFLAGS = -I$(kdir)/include -I$(kdir)/include/asm/mach-default \
 	-Wall -O2 -fomit-frame-pointer -fno-strict-aliasing -fno-common	 \
@@ -17,10 +20,12 @@ MODULE_CFLAGS = -I$(kdir)/include -I$(kd
 	-nostdinc -iwithprefix include					 \
 	-DMODULE -DKBUILD_BASENAME=nosy -DKBUILD_MODNAME=nosy -D__KERNEL__ 
 
-nosy.o nosy.mod.o : CFLAGS = $(MODULE_CFLAGS)
+EXTRA_CFLAGS := -Wall -Wcast-align -Wstrict-prototypes -O2 -DLINUX \
+	-I$(kdir)/include/asm-i386/mach-default
+
+obj-m        := nosy.o
 
-%.ko : %.o %.mod.o
-	ld -r nosy.o nosy.mod.o -o $@
+nosy.o nosy.mod.o : CFLAGS = $(MODULE_CFLAGS)
 
 %.mod.c : %.o
 	$(kdir)/scripts/modpost $(kdir)/vmlinux $<
@@ -34,6 +39,12 @@ dump : dump.o
 clean :
 	rm -rf nosy.ko *.o *.mod.c dump .*.cmd
 
+install :
+	if [ ! -d $(MODULESROOT)/misc ]; then \
+		mkdir -p -m 755 $(MODULESROOT)/misc ;\
+	fi
+	install -m 444 -o 0 -g 0 nosy.ko  $(MODULESROOT)/misc/nosy.ko
+
 dist :
 	svnversion . | egrep ^[0-9]+$$
 	rm -rf nosy-$(version)
@@ -41,3 +52,5 @@ dist :
 	cp $(dist-files) nosy-$(version)
 	echo SVN Revision $(shell svnversion .) > nosy-$(version)/REVISION
 	tar cfz nosy-$(version).tar.gz nosy-$(version)
+
+.PHONY: clean nosy-2.4 nosy-2.6 dist install



