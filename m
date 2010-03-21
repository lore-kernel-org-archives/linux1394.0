Date: Sun, 21 Mar 2010 19:22:52 +0100
From: "Matthias B." <msbREMOVE-THIS@winterdrache.de>
Subject: Re: Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20100321192252.49837035@ninja>
In-Reply-To: <20100227130317.0ac1fb37@ninja>
References: <20100214230427.1d549380@ninja>
	<4B81178D.1020501@s5r6.in-berlin.de>
	<20100227130317.0ac1fb37@ninja>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Sat, 27 Feb 2010 13:03:17 +0100
"Matthias B." <msbREMOVE-THIS@winterdrache.de> wrote:

> I have built a minimal kernel a few days ago with only the bare
> essentials to allow me to work and so far I've not had another lockup.
> But they were not frequent enough to allow me to draw any conclusions,
> yet. I'll have to observe at least for 1 or 2 weeks to be sure.


Okay, after several weeks without incident I compiled 1394 into my
kernel again today, and after just 1 hour of work my system locked up
hard again. All I did was check "Firewire driver stack" and "OHCI-1394
controllers" in menuconfig. The following is the diff between the
configuration that worked flawlessly for the past weeks and the broken
one:

@@ -1,7 +1,7 @@
 #
 # Automatically generated make config: don't edit
 # Linux kernel version: 2.6.32-gentoo-r6
-# Sun Mar  7 17:22:03 2010
+# Sun Mar 21 11:47:37 2010
 #
 # CONFIG_64BIT is not set
 CONFIG_X86_32=y
@@ -616,7 +616,10 @@
 #
 # See the help texts for more information.
 #
-# CONFIG_FIREWIRE is not set
+CONFIG_FIREWIRE=y
+CONFIG_FIREWIRE_OHCI=y
+CONFIG_FIREWIRE_OHCI_DEBUG=y
+# CONFIG_FIREWIRE_SBP2 is not set
 # CONFIG_IEEE1394 is not set
 # CONFIG_I2O is not set
 # CONFIG_MACINTOSH_DRIVERS is not set
@@ -1379,6 +1382,7 @@
 CONFIG_TRACING_SUPPORT=y
 # CONFIG_FTRACE is not set
 # CONFIG_PROVIDE_OHCI1394_DMA_INIT is not set
+# CONFIG_FIREWIRE_OHCI_REMOTE_DMA is not set
 # CONFIG_DMA_API_DEBUG is not set
 # CONFIG_SAMPLES is not set
 CONFIG_HAVE_ARCH_KGDB=y


MSB

-- 
Who is this General Failure,
and why is he reading my disk ?




