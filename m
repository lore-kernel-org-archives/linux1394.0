From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: Dlink , DFB A5, firewire/usb combo, Weird PCI?
Message-Id: <20031114104027.222f6e28.rddunlap@osdl.org>
In-Reply-To: <Pine.LNX.4.44.0311141750330.24915-100000@seaforn.home.net>
References: <20031114164521.GO7904@phunnypharm.org>
	<Pine.LNX.4.44.0311141750330.24915-100000@seaforn.home.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 14 10:46:02 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Phil <phil@seaforn.dircon.co.uk>
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net

On Fri, 14 Nov 2003 18:10:34 +0000 (GMT) Phil <phil@seaforn.dircon.co.uk> wrote:

| 	Hi,
| 
| Yup. First thing. I got:
| 
| phil:~ # /sbin/insmod
| /lib/modules/2.4.21-112-smp4G/kernel/drivers/ieee1394/ohci1394.o
| /lib/modules/2.4.21-112-smp4G/kernel/drivers/ieee1394/ohci1394.o:
| init_module: No such device
| Hint: insmod errors can be caused by incorrect module parameters,
| including invalid IO or IRQ parameters.
|       You may find more information in syslog or the output from dmesg
| 
| 
| 
| 	The Windoze docs says it is a "USB Root device" , which implies
| pilot erro on my part. Thing is as a combo device, how do I get to 1394 if
| it is seen as a USB?
| 
| Hotplug gives:
| Nov 14 13:08:03 phil kernel: usb-uhci.c: $Revision: 1.275 $ time 18:38:28
| Nov 12 2003
| Nov 14 13:08:03 phil kernel: usb-uhci.c: High bandwidth mode enabled
| Nov 14 13:08:03 phil kernel: usb-uhci.c: v1.275:USB Universal Host
| Controller Interface driver
| Nov 14 13:08:03 phil kernel: uhci.c: USB Universal Host Controller
| Interface driver v1.1
| Nov 14 13:08:03 phil /etc/hotplug/usb.rc[3771]: loaded HCD: usb-ohci
| 
| 
| 	Sorry, I am very confused , as USB<->1394 is presented as somewhat
| interchangeable.
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Looks like it has USB host controller and a 1394 host controller
on the adapter.


| On Fri, 14 Nov 2003, Ben Collins wrote:
| 
| > >
| > > 	Any one any ideas how to get started on this? There are windoze
| > > drivers....:-)
| > >
| > > 	Kernel is  Suse-9.0   2.4.21-112.
| >
| > Did you try loading the ohci1394 driver?
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
You might try loading the pcilynx controller driver then.
The photo from the DLink web site has a TI chip on it.
or is that just too unlikely?

--
~Randy
MOTD:  Always include version info.



