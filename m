content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: inappropriate use of in_atomic()
Message-ID: <9AB22454EB544F42AB0AEFF44DB325EF01B55B50@dlee2k05.ent.ti.com>
From: "Curran, Dominic" <dcurran@ti.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 10 21:09:24 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I know this is kinda OT, but I was hoping someone on this list could
clarify for me what Andrew is saying (because its new to me):

If I understand correctly, it OK to use in_atomic() in a LKM, BUT if
your code gets compiled straight into the kernel then it can become
unreliable (specifically when CONFIG_PREEMPT=3Dn).  Correct ?

Thanks for any clarification
dom=20

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Andrew
Morton
Sent: Thursday, March 10, 2005 10:40 PM
To: Paul Mackerras; Jean Tourrilhes; javier@tudela.mad.ttd.net;
linux-fbdev-devel@lists.sourceforge.net;
acpi-devel@lists.sourceforge.net; linux1394-devel@lists.sourceforge.net;
Roland Dreier
Cc: linux-kernel@vger.kernel.org
Subject: inappropriate use of in_atomic()



in_atomic() is not a reliable indication of whether it is currently safe
to call schedule().

This is because the lockdepth beancounting which in_atomic() uses is
only accumulated if CONFIG_PREEMPT=3Dy.  in_atomic() will return false
inside spinlocks if CONFIG_PREEMPT=3Dn.

Consequently the use of in_atomic() in the below files is probably
deadlocky if CONFIG_PREEMPT=3Dn:

	arch/ppc64/kernel/viopath.c
	drivers/net/irda/sir_kthread.c
	drivers/net/wireless/airo.c
	drivers/video/amba-clcd.c
	drivers/acpi/osl.c
	drivers/ieee1394/ieee1394_transactions.c
	drivers/infiniband/core/mad.c

Note that the same beancounting is used for the "scheduling while
atomic" warning, so if the code calls schedule with locks held, we won't
get a warning.  Both are tied to CONFIG_PREEMPT=3Dy.

The kernel provides no reliable runtime way of detecting whether or not
it is safe to call schedule().

Can we please find ways to change the above code to not use in_atomic()?

Then we can whack #ifndef MODULE around its definition to reduce
reoccurrences.  Will probably rename it to something more scary as well.

Thanks.


-------------------------------------------------------
SF email is sponsored by - The IT Product Guide
Read honest & candid reviews on hundreds of IT Products from real users.
Discover which products truly live up to the hype. Start reading now.
http://ads.osdn.com/?ad_id=3D6595&alloc_id=3D14396&op=3Dclick
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel



