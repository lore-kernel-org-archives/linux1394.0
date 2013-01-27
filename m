Date: Sun, 27 Jan 2013 17:05:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [FFADO-user] Problem getting ESI QuataFire 610 recognized by jack
Message-ID: <20130127170522.5fa8de91@stein>
In-Reply-To: <20130120110446.GC13621@marvin.atrad.com.au>
References: <20130106222724.GB1378@marvin.atrad.com.au>
	<50EA0C76.8020605@thefreecat.org> <50F312C6.9000602@thefreecat.org>
	<20130114033333.0c2539dc@stein> <50F4087A.2060204@thefreecat.org>
	<20130114164341.208a31c9@stein> <20130114165251.33f60204@stein>
	<50F49A11.4040101@thefreecat.org> <20130116144551.3074ad4d@stein>
	<50F9FC2F.1050405@thefreecat.org>
	<20130120110446.GC13621@marvin.atrad.com.au>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@just42.net>
Cc: linux1394-devel@lists.sourceforge.net, Jean-Christophe Boggio <ffado@thefreecat.org>, ffado-user@lists.sourceforge.net

(cross-posting to linux1394-devel)

On Jan 20 Jonathan Woithe wrote at ffado-user:
> Hi Jean-Christophe
> 
> I have only a limited opportunity to provide feedback this week.  Here goes
> something.
> 
> > Ok, I get my hands on the machine again.
> > /usr/bin/jackd -p 128 -R -P 60 -d firewire -n 3 -r 48000 -p 256 -v 6 2>&1 |tee jackerror6.txt
> > 
> > See attached file.
> 
> I will later. :-)
> 
> > I can't Ctrl-C from the terminal when jackd hangs.
> > 
> > What I see from ps auxwf :
> > root       766  0.0  0.1  49956  2872 ?        Ss   Jan18   0:00 /usr/sbin/sshd -D
> > root      1956  0.0  0.1  90160  3940 ?        Ss   02:21   0:00  \_ sshd: djedg [priv]  
> > djedg     2146  0.0  0.0  90160  1808 ?        S    02:21   0:00  |   \_ sshd: djedg@pts/0   
> > djedg     2147  0.2  0.3  31052  7960 pts/0    Ss   02:21   0:00  |       \_ -bash
> > djedg     2641  0.7  0.0      0     0 pts/0    D+   02:22   0:01  |           \_ [jackd]
> 
> What is djedg?  Whatever it is, it's in the uninterruptible sleep (D) state.
> That's interesting.
> 
> > dmesg says :
> > 
> > [14640.488249] INFO: task jackd:2641 blocked for more than 120 seconds.
> > [14640.488258] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
> > [14640.488265] jackd           D ffffffff81806240     0  2641   2147 0x00000000
> 
> This is curious - the jackd process is blocked for some reason which may be
> in the call trace (I'll try to get a chance to look at it more carefully
> soon).  At first glance it seems that perhaps the firewire kernel driver is
> getting itself into a knot.
> 
> Stefan: do you have any ideas?  I see fw_device_op_release() pretty high up.
> 
> These traces may explain why a reboot is needed after this happens: the
> driver probably thinks it's still busy indefinitely.
> 
> Of course the other thing worth pondering is why ffado is able to get the
> driver to do this.

To recollect:  Jean-Christophe has got an "O2 Micro, Inc. Firewire (IEEE
1394) [1217:00f7] (rev 02)".

A hang in fw_device_op_release() means that one or more outbound
asynchronous IEEE 1394 transactions have not been completed.  Most of such
transactions consist of the following steps, from the point of view of
firewire-core:
  - submit a request packet to the OHCI's asynchronous transmit DMA
  - get a "transmitted" event from the OHCI ( = an AT-req interrupt, which
    can be "received an ACK from the responder node", or "sent but did not
    receive an ACK", or some other event)
  - if sent and ACKed, start split transaction timeout timer
  - receive a response packet from the OHCI's asynchronous reception DMA
    and notify the application of the response
  - or, if no response was received before timeout, notify the application
    of the timeout; disregard a response if received after timeout

fw_device_op_release() waiting unsuccessfully = indefinitely for all
previously initiated transactions to finish (by response or by timeout or
by no-ack or similar event after submitting the request) means that we
either have a bug somewhere in firewire-core or firewire-ohci, or that the
OHCI-1394 hardware simply never sent us an AT-req interrupt.

I am certainly biased, but I believe much more in a hardware bug than a
driver bug.  I have seen this behavior with JMicron JMB381 already,
particularly if the controller was tasked with isochronous and
asynchronous I/O simultaneously, and I wouldn't be overly surprised to see
this kind of behavior also with controllers of the likes of O2Micro 00f7
rev 2.

In earlier implementations, we started the split transaction timeout timer
already when the request was put into the outbound DMA queue.  Since the
controller's AT DMA has a little but unknown latency itself, this was
wrong because this requester-local latency is not meant to be part of the
split transaction timeout; i.e. in some border cases we might have timed
out a transaction too early.  In these implementations, we revoked the
request from the outbound DMA queue if the timeout happened and we hadn't
received an AT-req IRQ already.  This was wrong too because there was
danger of the CPU and the OHCI trampling over DMA program memory at the
same time in uncoordinated manner.

But these older implementations were at least able to deal with such buggy
hardware.  I am convinced that we should reintroduce some aspects of the
older implementations.

However, breaking out of the indefinite wait for transaction completion
won't solve what I believe is the underlying problem in this particular
case:  The OHCI ceasing to send us any more DMA related interrupts
whenever it doesn't feel compelled to do so anymore.  If this is what
happens, then the solution would be to replace the controller by one of
a different brand that actually works.
-- 
Stefan Richter
-=====-===-= ---= ==-==
http://arcgraph.de/sr/



