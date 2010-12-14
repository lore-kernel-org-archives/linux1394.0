Message-ID: <4D072365.7090907@ladisch.de>
Date: Tue, 14 Dec 2010 08:57:25 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: use split transaction timeout only for split
	transactions
References: <4D0625F2.4080508@ladisch.de> <20101213192621.53602727@stein>
In-Reply-To: <20101213192621.53602727@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Dec 13 Clemens Ladisch wrote:
> > Instead of starting the split transaction timeout timer when any request
> > is submitted, start it only when the destination's ACK_PENDING has been
> > received.  This prevents us from using a timeout that is too short, and,
> > if the controller's AT queue is emptying very slowly, from cancelling
> > a packet that has not yet been sent.
> 
> Good idea overall.  
> 
> Alas it will worsen the effects seen when a JMicron controller lets its
> DMAs die.  (My observation with a JMB381 [197b:2380] revision 0:  This
> happens rarely when a bus reset happens during asynchronous I/O, rarely
> when asynchronous I/O and low-bandwidth isochronous I/O is mixed, very
> very quickly when async I/O and high-bandwidth isochronous I/O is
> mixed.)  Then, AT-req events won't come in anymore -> transactions will
> never finish -> e.g. workqueue jobs will get stuck.
> 
> How do we handle this?  Just add a printk to fw-ohci's pci_probe that
> advises people not to use a FireWire controller if it is a JMicron one?

Somehow detect this condition, log an error message, and cancel all
submitted packets.

Does the DMA context actually die, i.e., set the "dead" bit?  If not, we
need some watchdog timer (and then we might run the context tasklet
anyway, maybe only the interrupt reporting is broken).

In any case, the interrupt handler should check for unrecoverableError.


BTW, JMicron has a Windows filter driver to work around this(?) bug.
Its setup.ini contains the following:
| ; [CustomSettings Definition]
| ;  CustomSetting1:  Customized Setting Flag. Bit Defintion would be appened later
| ;  CustomSetting2:  D3E Waiting Minutes (Max 65535)
| 
| ; [CustomSetting1 Bit Definition]
| ; Bit[0]  (0x00000001): Force D3E Always Enable. Ignore PCI Config ACh Bit[6] BIOS Setting.
| ; Bit[1]  (0x00000002): Enable D3E Supporting.
| ; Bit[3]  (0x00000008): Setup 1394 setting when Disk resume form S4.
| ; Bit[8]  (0x00000100): Monitor Hotplug Status
| ; Bit[9]  (0x00000200): Monitor 1394 Isochronous Interrupt
| ; Bit[10] (0x00000400): Set 1394 FIFO Settings V1.9
| ; Bit[11] (0x00000800): Set 1394 FIFO Settings for DV Compatibility
| ; Bit[16] (0x00010000): Do not check the Controller is 380 or 381.
|                         Default the Filter Driver would skip D3E operation if controller is 380.
| 
| CustomSetting1=0x00000200
| CustomSetting2=0x00000005

I don't know what "Monitor 1394 Isochronous Interrupt" means.


Regards,
Clemens



