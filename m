From: Phil <phil@seaforn.dircon.co.uk>
Subject: Re: Dlink , DFB A5, firewire/usb combo, Weird PCI?
In-Reply-To: <20031114164521.GO7904@phunnypharm.org>
Message-ID: <Pine.LNX.4.44.0311141750330.24915-100000@seaforn.home.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 14 10:11:10 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

	Hi,

Yup. First thing. I got:

phil:~ # /sbin/insmod
/lib/modules/2.4.21-112-smp4G/kernel/drivers/ieee1394/ohci1394.o
/lib/modules/2.4.21-112-smp4G/kernel/drivers/ieee1394/ohci1394.o:
init_module: No such device
Hint: insmod errors can be caused by incorrect module parameters,
including invalid IO or IRQ parameters.
      You may find more information in syslog or the output from dmesg



	The Windoze docs says it is a "USB Root device" , which implies
pilot erro on my part. Thing is as a combo device, how do I get to 1394 if
it is seen as a USB?

Hotplug gives:
Nov 14 13:08:03 phil kernel: usb-uhci.c: $Revision: 1.275 $ time 18:38:28
Nov 12 2003
Nov 14 13:08:03 phil kernel: usb-uhci.c: High bandwidth mode enabled
Nov 14 13:08:03 phil kernel: usb-uhci.c: v1.275:USB Universal Host
Controller Interface driver
Nov 14 13:08:03 phil kernel: uhci.c: USB Universal Host Controller
Interface driver v1.1
Nov 14 13:08:03 phil /etc/hotplug/usb.rc[3771]: loaded HCD: usb-ohci


	Sorry, I am very confused , as USB<->1394 is presented as somewhat
interchangeable.


	PHiL



On Fri, 14 Nov 2003, Ben Collins wrote:

> >
> > 	Any one any ideas how to get started on this? There are windoze
> > drivers....:-)
> >
> > 	Kernel is  Suse-9.0   2.4.21-112.
>
> Did you try loading the ohci1394 driver?
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/
>




