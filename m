Subject: Re: buses without isochronous manager
From: Bernard Leach <leachbj@bouncycastle.org>
In-Reply-To: <1076106442.6592.625.camel@stevek.sncorp.intranet.com>
References: <1076098671.2084.5.camel@localhost>
	 <1076101512.6592.595.camel@stevek.sncorp.intranet.com>
	 <1076103064.2090.17.camel@localhost>
	 <1076106442.6592.625.camel@stevek.sncorp.intranet.com>
Message-Id: <1076159627.2127.13.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  7 08:10:31 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-02-06 at 23:27, Steve Kinneberg wrote:
> On Fri, 2004-02-06 at 13:31, Bernard Leach wrote:
> > On Fri, 2004-02-06 at 22:05, Steve Kinneberg wrote:
> > > On Fri, 2004-02-06 at 12:17, Bernard Leach wrote:

> > The environment is the iPod port of uClinux and the 1394 hardware isn't
> > isochronous capable.  I'm not sure if this means it isn't IRM capable
> > also but its not setting the contend flag on the self-id.
> 
> IIRC, the chip set in the iPod isn't event cycle master capable, much
> less isochronous capable.  Given that it is a requirement for IRM
> capable nodes to be isochronous capable as well, I believe the proper
> thing in the Linux 1394 stack would be to completely disable all IRM
> relevant operations based on the the chip set capability rather than
> just skip over some of the IRM stuff because host->irm_id is -1.

I think the iPod chip is cycle master capable but I'm not sure how that
helps :)

Certainly if the node isn't IRM capable then it should try and be, but I
think the code already does that (host->is_irm?).

In this case the node isn't IRM and is looking for the bus' IRM and
there isn't one (irm_id = -1) so the node ends up doing a broadcast read
which to me seems wrong.

> I suppose it is likely that future embedded systems may use chips
> similar to what's used in the iPod, so consideration should be taken for
> disabling the IRM based on chip set capabilities.  It shouldn't be too
> hard to implement.  Regardless, it's a pretty safe bet that the 2.4 code
> will not officially have that ability.

Seems to make sense.  Other than the bug above though there doesn't seem
to be any ill-effects though :)

The other patch I meant to post was the following.  It just fixes a
compile problem when the procfs is not enabled.

cheers,
bern.

--- ieee1394_core.c     25 Jan 2004 11:29:10 -0000      1.1.1.1
+++ ieee1394_core.c     29 Jan 2004 00:51:48 -0000      1.4
@@ -1235,7 +1235,9 @@
        /* it's ok to pass a NULL devfs_handle to devfs_unregister */
        devfs_unregister(ieee1394_devfs_handle);
  
+#ifdef CONFIG_PROC_FS
        remove_proc_entry("ieee1394", proc_bus);
+#endif
 }




