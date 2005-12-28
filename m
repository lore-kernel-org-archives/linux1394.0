Message-ID: <43B2BAAE.30501@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: patch for external build of linux1394 kernel modules
References: <43B2B08B.2010002@joow.be>
In-Reply-To: <43B2B08B.2010002@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 28 08:18:04 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ok, I aready found out some problems with this makefile, does anybody 
have something similar?

Pieter

Pieter Palmers wrote:

> I modified the Makefile in order to be able to build the linux1394 
> modules from outside the kernel tree. It works for external builds, 
> but I haven't got a kernel source tree set up here, so I cant test if 
> it breaks in-kernel compilation.
>
> I am no makefile expert either so probably it is not very clean 
> (especially the oui.c stuff). But it compiles.
>
> Can someone verify & check this? And maybe commit?
>
> Pieter
>
>------------------------------------------------------------------------
>
>Index: Makefile
>===================================================================
>--- Makefile	(revision 1334)
>+++ Makefile	(working copy)
>@@ -1,7 +1,24 @@
> #
> # Makefile for the Linux IEEE 1394 implementation
> #
>+# based upon the Makefile for the Linux Wireless network device drivers.
>+#
>+# Original makefile by Peter Johanson
>+#
>+# Modifications for external build by Pieter Palmers
>+#
> 
>+ifndef CONFIG_IEEE1394
>+
>+EXTERNAL_BUILD=y
>+CONFIG_IEEE1394=m
>+CONFIG_IPW_DEBUG=y
>+CONFIG_IPW_QOS=y
>+CONFIG_SHELL=/bin/sh
>+else 
>+
>+endif
>+
> ieee1394-objs := ieee1394_core.o ieee1394_transactions.o hosts.o \
> 		 highlevel.o csr.o nodemgr.o oui.o dma.o iso.o \
> 		 csr1212.o config_roms.o
>@@ -17,10 +34,114 @@
> obj-$(CONFIG_IEEE1394_AMDTP) += amdtp.o
> obj-$(CONFIG_IEEE1394_CMP) += cmp.o
> 
>+ifdef KBUILD_EXTMOD
>+	EXTRA_CFLAGS += -I$(KBUILD_EXTMOD)
>+endif
>+
>+#
>+# Begin dual Makefile mode here.  First we provide support for when we
>+# are being invoked by the kernel build system
>+#
>+ifneq ($(KERNELRELEASE),)
>+EXTRA_CFLAGS += -DCONFIG_PM
> quiet_cmd_oui2c = OUI2C   $@
>       cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
> 
> targets := oui.c
> $(obj)/oui.o: $(obj)/oui.c
>-$(obj)/oui.c: $(src)/oui.db $(src)/oui2c.sh FORCE
>-	$(call if_changed,oui2c)
>+ $(obj)/oui.c: $(src)/oui.db $(src)/oui2c.sh FORCE
>+ 	$(call if_changed,oui2c)
>+
>+else 
>+# Here we begin the portion that is executed if the user invoked this Makefile
>+# directly.
>+
>+# KSRC should be set to the path to your sources
>+# modules are installed into KMISC
>+KVER  := $(shell uname -r)
>+KSRC := /lib/modules/$(KVER)/build
>+KMISC := /lib/modules/$(KVER)/kernel/drivers/ieee1394/
>+KMISC_INC := /lib/modules/$(KVER)/include
>+
>+# KSRC_OUTPUT should be overridden if you are using a 2.6 kernel that
>+# has it's output sent elsewhere via KBUILD_OUTPUT= or O=
>+KSRC_OUTPUT := $(KSRC)
>+
>+PWD=$(shell pwd)
>+
>+VERFILE := $(KSRC_OUTPUT)/include/linux/version.h
>+KERNELRELEASE := $(shell \
>+	if [ -r $(VERFILE) ]; then \
>+		(cat $(VERFILE); echo UTS_RELEASE) | \
>+		$(CC) -I$(KSRC_OUTPUT) $(CFLAGS) -E - | \
>+		tail -n 1 | \
>+		xargs echo; \
>+        else \
>+		uname -r; \
>+	fi)
>+
>+MODPATH := $(DESTDIR)/lib/modules/$(KERNELRELEASE)
>+
>+
>+all: oui modules
>+
>+oui:
>+	/bin/sh ./oui2c.sh < oui.db > oui.c;
>+
>+clean:
>+	rm -f *.mod.c *.mod *.o *.ko .*.cmd .*.flags .lst *.lst
>+	rm -rf $(PWD)/tmp
>+	for file in *.{c,h}; do \
>+		sed -i -e "s:\ *$$::g" -e "s:\t*$$::g" $$file; \
>+	done
>+
>+distclean: clean
>+	rm -f tags TAGS
>+
>+TMP=$(PWD)/tmp
>+MODVERDIR=$(TMP)/.tmp_versions
>+
>+modules:
>+	mkdir -p $(MODVERDIR)
>+ifdef ($(KSRC_OUTPUT)/.tmp_versions)
>+	-cp $(KSRC_OUTPUT)/.tmp_versions/*.mod $(MODVERDIR)
>+endif
>+ifeq ($(KSRC),$(KSRC_OUTPUT)) # We're not outputting elsewhere
>+ifdef ($(KSRC)/.tmp_versions)
>+	-cp $(KSRC)/.tmp_versions/*.mod $(MODVERDIR)
>+endif
>+	$(MAKE) -C $(KSRC) M=$(PWD) MODVERDIR=$(MODVERDIR) modules
>+else # We've got a kernel with seperate output, copy the config, and use O=
>+	mkdir -p $(TMP)
>+	cp $(KSRC_OUTPUT)/.config $(TMP)
>+	$(MAKE) -C $(KSRC) M=$(PWD) MODVERDIR=$(MODVERDIR)) O=$(PWD)/tmp modules
>+endif
>+
>+install: modules
>+	install -d $(KMISC)
>+	install -m 644 -c $(addsuffix .ko,$(list-m)) $(KMISC)
>+	/sbin/depmod -a
>+
>+uninstall:
>+	rm -rf $(addprefix $(KMISC),$(addsuffix .ko,$(list-m)))
>+	/sbin/depmod -a
>+
>+
>+endif
>+
>+
>+.PHONY: TAGS tags check_inc
>+
>+RCS_FIND_IGNORE := \( -name SCCS -o -name BitKeeper -o -name .svn -o -name CVS \) -prune -o
>+define all-sources
>+	( find . $(RCS_FIND_IGNORE) -name '*.[chS]' -print )
>+endef
>+
>+TAGS:
>+	$(all-sources) | etags -
>+tags:
>+	rm -f $@
>+	CTAGSF=`ctags --version | grep -i exuberant >/dev/null && echo "-I __initdata,__exitdata,EXPORT_SYMBOL,EXPORT_SYMBOL_NOVERS"`; \
>+	$(all-sources) | xargs ctags $$CTAGSF -a
>+
>+
>  
>




