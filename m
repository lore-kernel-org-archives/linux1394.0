Message-ID: <47546A40.3000500@s5r6.in-berlin.de>
Date: Mon, 03 Dec 2007 21:42:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack), version
	2
References: <47506052.6030400@redhat.com> <4751D4DD.8060205@s5r6.in-berlin.de>
	<47539820.7020606@redhat.com> <47544C46.4090402@redhat.com>
	<47546646.2020504@s5r6.in-berlin.de>
In-Reply-To: <47546646.2020504@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>>>> Also on i386, dvgrab successfully grabs via a NEC based OHCI 1.0 CardBus
>>>> card.  Except that it segfaults on exit.

> I just fetched dvgrab from CVS and, according to cvs log, there is
> "bugfix segfault on StopThread() on reported by Jarod Wilson" in it.
> Built dvgrab and it still segfaults.  Note, this is only on i386 SMP,
> not on x86-64 SMP.  Haven't tried i386 UP yet.  (This test done with
> your OHCI 1.0 v3 patch.)

Correction:  Only segfaults on ^C and when exiting after a duration
specified with -d.  Does not segfault anymore when switching to a new
output file after the -s size is reached.  I.e. it's totally harmless
now since creating as many files as the total duration requires does
work now.  Thanks for the pointer, Jarod (and for the fix, Dan).
-- 
Stefan Richter
-=====-=-=== ==-- ---==
http://arcgraph.de/sr/



