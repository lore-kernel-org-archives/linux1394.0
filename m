Date: Mon, 17 Dec 2012 08:00:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does
	notreturn
Message-ID: <20121217080005.2eddabd0@stein>
In-Reply-To: <32bbe57dcc264b79866be09a7b1afa22@kabelmail.de>
References: <32bbe57dcc264b79866be09a7b1afa22@kabelmail.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ralf.moder@kabelmail.de
Cc: linux1394-devel@lists.sourceforge.net

On Dec 17 ralf.moder@kabelmail.de wrote:
> Well, that is possible (and i will test it today) but not very probably
> because with the same hardware but kernel 2.4.31 and old firewire stack
> (ieee1394) we never had such problems.
> 
>  Ralf Moder
>   Von: stefanr@s5r6.in-berlin.de
>  Gesendet: 14.12.2012 20:18
>  An: muadib1968@kabelmail.de
>  Kopie: linux1394-devel@lists.sourceforge.net
>  Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) does notreturn
> 
>  On Dec 14 Ralf Moder wrote:
>  > Actual kernel version: 3.4.10 
>  [...]
>  > wait_for_completion [...] never returns in case of failure. A bus reset
>  > at a bad moment was my first suspicion but a firespy trace from all lock
>  > requests looks good. For every lock request there is also a lock response. 
> 
>  But are there also AT-req and AR-resp interrupts issued by the local link
>  layer controller? IIRC the drivers rely on receiving those.

Notably, missing AT-req would hang fw_run_transaction(), again IIRC.

>  OTOH certain
>  buggy LLCs (the JMicron ones) occasionally drop into the state in which
>  they don't send DMA related interrupts anymore, and thereby block our
>  kernel threads indefinitely.

The older kernel drivers did not hang in this way, nor did the newer
kernel drivers up until some point.  Earlier, the drivers observed a
time-out and retracted packets from the outgoing DMA queue which had
already been made visible to the LLC.  Now, we never do that but wait for
the LLC to generate an AT-req event.  (Exception: bus_reset_work() drains
packets from the two AT queues without AT-req/resp events.)  This change
was done because the former strategy lacked synchronization between CPU
and PCI device.  So we traded race condition against DoS.

However; first let's see whether you get interrupts.
-- 
Stefan Richter
-=====-===-- ==-- =---=
http://arcgraph.de/sr/



