Subject: Re: [PATCH] Re: OHCI and "unsolicited response packet received"
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <40194762.9080703@york.ac.uk>
References: <20040127035405.61552.qmail@web40603.mail.yahoo.com>
	 <1075221610.14283.23.camel@stevek.sncorp.intranet.com>
	 <1075316459.6592.49.camel@stevek.sncorp.intranet.com>
	 <40194762.9080703@york.ac.uk>
Message-Id: <1075403083.6592.103.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 30 10:46:54 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Phillip Michael Jordan <pmj110@york.ac.uk>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-01-29 at 09:48, Phillip Michael Jordan wrote:
> Hi,
> 
> I've tried the patch, and I hope my feedback is relevant and useful.
> 
> Steve Kinneberg wrote:
> > I've attached a patch that fixes my problem.  It should also allow the
> > ohci1394.c's transmit complete tasklet to become a tasklet again rather
> > than be directly called from the interrupt.  I am hoping to get feedback
> > on this patch prior to committing it.
> 
> > The main thing this patch does is it puts packets in the
> > host->pending_packets list prior to actually sending the packet out. 
> > This allows the response handler to find the associated request in the
> > event that the sent indication comes after the response is received. 
> > This is all based on the observation that if a response is received,
> > then the ack code for the associated request cannot be one of the
> > busy/error codes.
> 
> So basically, it should fix the "unsolicited response packet received - 
> no tlabel match" issue? If not, you can probably safely ignore my email, 
>   and my apologies for the misunderstanding.
> 
> If it does:
> I've tried the patch against revision 1110, and revision 1111 (which 
> seems to already have the patch applied), against 2.6.2-rc2. 

The patch has not been committed to the svn repository yet.  The patch
was actually made against revision 1111.  The patch may not work
properly under 2.6 as I haven't tested the 2.6 changes (haven't had the
time to setup a 2.6 machine).  There may be some differences between 2.4
and 2.6 that I haven't taken into account.

> Unfortunately, I'm still getting the unsolicited response packet errors, 
> which appear to cause a bus reset, and subsequent reconnect to the SBP2 
> device. This happens a few times, and then the whole thing dies, causing 
> SBP and SCSI errors.

In theory, with my patch, only truly unsolicited response packets should
generate the message.  If you enable verbose debugging, it should be
possible to see if that really is the case (assuming that the extra
messages don't hide the problem).  It would probably be helpful, if you
could post a log of the problem with verbose debug enabled.

> 
> What seems to have changed, though is that after a few seconds, the sbp2 
> device is detected again, and the driver logs into it, but communication 
> with it seems pretty broken. Before the patch it just didn't see it 
> anymore, and I had to disconnect the cable, reset the sbp2 drive and 
> reconnect it, at which the scenario restarted from the beginning.
> 
> The hardware is a
> 02:01.2 FireWire (IEEE 1394): Texas Instruments PCI4451 IEEE-1394 Controller
> (from lspci, uses ohci1394)
> and an Oxford 911G sbp2 device.
> 
> Note that the problems only occur with this hardware combination, the 
> Oxford 911 works fine with my NEC and nForce2 controllers, and the TI 
> controller works fine with an apple iPod, and eth1394 works between the 
> controllers.
> 
> I've documented the problem on the 1394-user list before.
> 
> If any more info from my setup might be useful to you, please let me 
> know, I'll try whatever you want me to do.
> 
> Cheers,
> Phil
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





