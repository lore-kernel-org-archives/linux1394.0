Message-ID: <47546646.2020504@s5r6.in-berlin.de>
Date: Mon, 03 Dec 2007 21:25:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack), version
	2
References: <47506052.6030400@redhat.com> <4751D4DD.8060205@s5r6.in-berlin.de>
	<47539820.7020606@redhat.com> <47544C46.4090402@redhat.com>
In-Reply-To: <47544C46.4090402@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Jarod Wilson wrote:
>> Stefan Richter wrote:
>>> Also on i386, dvgrab successfully grabs via a NEC based OHCI 1.0 CardBus
>>> card.  Except that it segfaults on exit.
...
>> I believe the segfault on exit is fixed in post-3.0 dvgrab cvs, which
>> carries a fix based on a patch I put into the Fedora dvgrab a little
>> while back.
>>
>> https://bugzilla.redhat.com/show_bug.cgi?id=331271
> 
> I'm pretty sure that both segfaults you saw were indeed that same issue,
> as I just got a capture that spanned 3 files w/o a problem.

I just fetched dvgrab from CVS and, according to cvs log, there is
"bugfix segfault on StopThread() on reported by Jarod Wilson" in it.
Built dvgrab and it still segfaults.  Note, this is only on i386 SMP,
not on x86-64 SMP.  Haven't tried i386 UP yet.  (This test done with
your OHCI 1.0 v3 patch.)
-- 
Stefan Richter
-=====-=-=== ==-- ---==
http://arcgraph.de/sr/



