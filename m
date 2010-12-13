Date: Mon, 13 Dec 2010 19:26:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: use split transaction timeout only for split
	transactions
Message-ID: <20101213192621.53602727@stein>
In-Reply-To: <4D0625F2.4080508@ladisch.de>
References: <4D0625F2.4080508@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 13 Clemens Ladisch wrote:
> Instead of starting the split transaction timeout timer when any request
> is submitted, start it only when the destination's ACK_PENDING has been
> received.  This prevents us from using a timeout that is too short, and,
> if the controller's AT queue is emptying very slowly, from cancelling
> a packet that has not yet been sent.

Good idea overall.  

Alas it will worsen the effects seen when a JMicron controller lets its
DMAs die.  (My observation with a JMB381 [197b:2380] revision 0:  This
happens rarely when a bus reset happens during asynchronous I/O, rarely
when asynchronous I/O and low-bandwidth isochronous I/O is mixed, very
very quickly when async I/O and high-bandwidth isochronous I/O is
mixed.)  Then, AT-req events won't come in anymore -> transactions will
never finish -> e.g. workqueue jobs will get stuck.

How do we handle this?  Just add a printk to fw-ohci's pci_probe that
advises people not to use a FireWire controller if it is a JMicron one?
-- 
Stefan Richter
-=====-==-=- ==-- -==-=
http://arcgraph.de/sr/



