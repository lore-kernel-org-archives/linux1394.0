Date: Fri, 8 Feb 2013 15:52:04 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
Message-ID: <20130208155204.77facd86@stein>
In-Reply-To: <240e223e92524cb68e6f8ed5aa200d23@kabelmail.de>
References: <240e223e92524cb68e6f8ed5aa200d23@kabelmail.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ralf.moder@kabelmail.de
Cc: linux1394-devel@lists.sourceforge.net, Stephan Gatzka <stephan@gatzka.org>

On Feb 08 ralf.moder@kabelmail.de wrote:
> Detailed investigations have revealed that:
> 
> The deadlock occurs whenever several bus resets occur in rapid succession.
> The self-id-complete interrupt is therefore repeatedly triggered and
> queue_work () is called. I have now printed the return value of
> queue_work () and if this function returns 0, this leads to deadlock.

Good catch.  Thank you very much for this analysis.

> 0 means that bus_reset_work () could not be hooked into the queue because
> bus_reset_work () is from the previous self-id-complete interrupt still
> not completely gone through and is still hanging in the queue.
> 
> So if a fw_run_transaction () is interrupted by the current bus reset,
> but the corresponding bus reset handler can not be hooked into the queue,
> it could come to a deadlock, right?

It should not deadlock.  I will need to look closer why this could happen.

> Is it possible to run the bus_reset_work () in a tasklet, so that it can
> not be interrupted?

It was originally implemented as a tasklet, but Stephan converted it to a
worklet.  This change was released in kernel 3.2.  It was necessary in
order to implement support of the Texas Instruments TSB41BA3D phy, which
requires the self-ID-complete handler to call functions that may sleep.
-- 
Stefan Richter
-=====-===-= --=- -=---
http://arcgraph.de/sr/



