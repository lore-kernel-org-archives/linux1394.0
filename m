Message-ID: <469E333C.5070905@s5r6.in-berlin.de>
Date: Wed, 18 Jul 2007 17:35:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fix memory leak of fw_request instances
References: <tkrat.32fbb3d3c7e7bfd6@s5r6.in-berlin.de>
	<1184766185.4542.7.camel@hinata.boston.redhat.com>
In-Reply-To: <1184766185.4542.7.camel@hinata.boston.redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On a related note, I just remembered that we don't handle the posted
> write error interrupt.

In Linux 2.6.17 I added a simple stupid

    reg_write(ohci, OHCI1394_IntMaskSet,
              ...
              OHCI1394_postedWriteErr |
...

    if (event & OHCI1394_postedWriteErr) {
        PRINT(KERN_ERR, "physical posted write error");
        /* no recovery strategy yet, had to involve protocol drivers */
    }

to ohci1394.  I very rarely saw it myself when I did some unholy
experiments, and I only remember one user report of it so far:
http://bugzilla.kernel.org/show_bug.cgi?id=7569#c25

Google doesn't have any other report in its index.

> I'm still seeing reports of problems where
> fw-sbp2 stalls, and I'm wondering if that could be the problem.

Unlikely if we extrapolate from the old stack...  But then the new stack
may make everything behave just a little bit different in unexpected ways.

> It's
> pretty hard to handle this error case correctly, but just acknowledging
> the interrupt might help, since I think it could stall all physical I/O
> until the event bit is cleared.

The spec allows the LLC to fall back to split write transactions with
response subaction after the PCI access succeeded, _or_ to block all
further write requests to the posted write area by ack_busy_*.  So yes,
it could stall everything.  But then it would at least fail noticably,
while merely intermittent posted write errors might cause silent data
corruption since the sender was told that these writes succeeded.

> The SCSI stack will retry
> automatically, we just need to get the data flowing again.

With the current implementation in Linux1394 and Juju, the SCSI stack
will only retry if the posted write error incidentally affected a status
write.
-- 
Stefan Richter
-=====-=-=== -=== =--=-
http://arcgraph.de/sr/



