Subject: Re: problems with my avc cam
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1054937605.1299.11.camel@jabawack.canini.org>
References: <1054937605.1299.11.camel@jabawack.canini.org>
Message-Id: <1055012461.28202.36.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun  7 12:03:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Marco Canini <m.canini@libero.it>
Cc: linux1394-user <linux1394-user@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-06-06 at 18:13, Marco Canini wrote:
> hi, i've bought a canon mv500i and i wanted to test linux support for
> firewire.
> so i took kernel 2.5.70 and i enabled a couple of things:

I am having problems with a bus reset loop on new versions of ieee1394
with my DV camera. When the camera wants to be root, ieee1394/nodemgr
determines that the camera is not capable of being an isochronous
resource manager and emits a bus reset. I just commented out the
relevant part of nodemgr.c to make it work.

> ohci1394: $Rev: 931 $ Ben Collins <bcollins@debian.org>
> ohci1394_0: Unexpected PCI resource length of 1000!
> ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[de800000-de8007ff] \
> MaxPacket=[2048]
> video1394: Installed video1394 module
> raw1394: /dev/raw1394 device initialized
> 
Is this with the camera plugged in? What does dmesg say after you have
plugged in the camera?






