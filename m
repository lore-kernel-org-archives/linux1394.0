From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 1/6] nosy module: Fix building on 2.6
Message-ID: <20040914171840.GN25801@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 14 10:19:16 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

This patch fixes problems that prevented the module from building on 2.6.
 - Fixed arguments to _IOR and _IOW macros (2.6 added an error check that
   catches this problem).
 - Makefile now uses 2.6 build system for builds on kernels other than 2.4.

Also tested on 2.4.20.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: nosy.quilt/nosy-user.h
===================================================================
--- nosy.quilt.orig/nosy-user.h	2004-09-10 17:10:18.000000000 -0400
+++ nosy.quilt/nosy-user.h	2004-09-10 17:11:32.000000000 -0400
@@ -4,10 +4,10 @@
 #include <asm/ioctl.h>
 #include <asm/types.h>
 
-#define NOSY_IOC_GET_STATS _IOR('&', 0, sizeof (struct nosy_stats))
+#define NOSY_IOC_GET_STATS _IOR('&', 0, struct nosy_stats)
 #define NOSY_IOC_START     _IO('&', 1)
 #define NOSY_IOC_STOP      _IO('&', 2)
-#define NOSY_IOC_FILTER    _IOW('&', 2, sizeof (__u32))
+#define NOSY_IOC_FILTER    _IOW('&', 2, __u32)
 
 #define TCODE_WRITE_QUADLET         0x0
 #define TCODE_WRITE_BLOCK           0x1
Index: nosy.quilt/Makefile
===================================================================
--- nosy.quilt.orig/Makefile	2003-08-05 16:59:53.000000000 -0400
+++ nosy.quilt/Makefile	2004-09-13 13:07:21.108273832 -0400
@@ -1,21 +1,17 @@
 CC = gcc
 
-targets = nosy.o dump
+targets = module dump
 
 all : $(targets)
 
-
-kernel = /usr/src/linux-2.4
-
-MODULE_CFLAGS = -D__KERNEL__ -I$(kernel)/include			\
-	-Wall -O2 -fomit-frame-pointer -fno-strict-aliasing -fno-common	\
-	-I$(kernel)/arch/i386/mach-generic				\
-	-nostdinc -iwithprefix include					\
-	-DMODULE -DKBUILD_BASENAME=nosy
-
-nosy.o : nosy.c
-	gcc -c $(MODULE_CFLAGS) -o $@ $<
-
+ifndef KVER
+KVER := $(shell uname -r)
+endif
+MODULESROOT := /lib/modules/$(KVER)
+ifndef KSRC
+KSRC := $(MODULESROOT)/build
+endif
+VERPART := $(shell echo $(KVER) | sed -e 's/\([[:digit:]]*\.[[:digit:]]*\)\..*/\1/')
 
 CFLAGS = -Wall -O2 -g
 LDFLAGS = -g
@@ -24,4 +20,30 @@ LDLIBS = -lpopt
 dump : dump.o
 
 clean :
-	rm -rf $(targets) *.o
+	rm -f dump *.o *.ko *.mod.? *.o.cmd *.ko.cmd
+
+install: all
+	if [ ! -d $(MODULESROOT)/misc ]; then \
+		 mkdir -p -m 755 $(MODULESROOT)/misc ;\
+	fi
+	install -m 444 -o 0 -g 0 nosy.ko   $(MODULESROOT)/misc/nosy.ko
+
+PWD	:= $(shell pwd)
+
+ifeq ($(VERPART),2.4)
+MODULE_CFLAGS = -D__KERNEL__ -I$(KSRC)/include			\
+	-Wall -O2 -fomit-frame-pointer -fno-strict-aliasing -fno-common	\
+	-I$(KSRC)/arch/i386/mach-generic				\
+	-nostdinc -iwithprefix include					\
+	-DMODULE -DKBUILD_BASENAME=nosy
+module: nosy.c
+	gcc -c $(MODULE_CFLAGS) -o $@ $<
+else
+module: nosy.c
+	$(MAKE) -C $(KSRC) SUBDIRS=$(PWD) modules
+endif
+
+EXTRA_CFLAGS := -Wall -Wcast-align -Wstrict-prototypes -O2 -DLINUX -I$(KSRC)/include/asm-i386/mach-default
+obj-m        := nosy.o 
+
+.PHONY: default clean module install
-- 



