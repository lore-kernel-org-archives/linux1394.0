Message-ID: <20040127035405.61552.qmail@web40603.mail.yahoo.com>
From: Vladimir Avdonin <vldmrrr@yahoo.com>
Subject: Re: OHCI and "unsolicited response packet received"
In-Reply-To: <1075167674.6862.346.camel@stevek.sncorp.intranet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 26 20:12:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve,

I've seen this behavior on tsb12lv32 gplynx when I was making driver for
uclinux. That was in the summer so I vaguely remember my workaround. From
looking at that code now it seems that I kept submitted packet around until
there was either an ack or response. Here is relevant part of receiving
tasklet:

// If there is current packet is waiting for this response, acknowledge it now
// gplynx will report when it will be too late
if (lynx->submitted_packet != NULL &&
	lynx->submitted_packet->tcode == (tcode-2) &&
	lynx->submitted_packet->tlabel == ((q0 &
GPLYNX_HDR_TLABEL_MSK)>>GPLYNX_HDR_TLABEL_LSB)
) {
// printk(KERN_ERR "Response before ack: 0x%08x\n",q0);
	hpsb_packet_sent(lynx->host,lynx->submitted_packet,2);
	lynx->packet_acknowledged = 1;
}
  
As you see I saved only single packet, so this probably still did not work
particularly well.

Vladimir

--- Steve Kinneberg <kinnebergsteve@acmsystems.com> wrote:
> I think I've found a particularly unpleasant bug in TI's TSB12LV26 OHCI
> chip.  What I've found is that if a response packet is sufficiently
> close to its associated request packet, that the TSB12LV26 will generate
> and interrupt for the response packet, then generate another interrupt
> for the request's ack packet after the response packet interrupt.
> 
> Below is an excerpt from logging of my test code:
> 
> 1:channel_lock_req(): ch lk rq: ch: 0    nodeid: ffc7    tlabel: 2f
>                         arg: fffffffeffffffff
>                        data: 7ffffffeffffffff
> 2:ieee1394: tlabel recv'd: 2f   (ohci int cnt: 419)
> 3:ieee1394: unsolicited response packet received - no tlabel match: 2f
>              (ohci int cnt: 419)
> 4:ieee1394: tlabel sent: 2f    (ohci int cnt: 421)
> 
> In the above excerpt, line 1 is printed just prior to calling
> hpsb_send_packet().  "ohci int cnt" is just a counter that is
> incremented each time the ohci interrupt handler runs.  You'll notice
> that in lines 2 and 3 that the response packet is handled in the
> interrupt prior to interrupt returning the ack code.
> 
> Looking at the packets captured on a FireWire snooper, I can plainly see
> that the lock request goes out and a response (indicating successful
> update) is sent immediately after the request.
> 
> This can be triggered every single time I run my code.
> 
> If anybody has any suggestions as to how to handle this in software, I'd
> greatly appreciate it.  Changing "cards" is not an option, this is on an
> embedded system with custom hardware.
> 
> Thanks,
> -- 
> Steve Kinneberg
> ACM Systems
> (916) 463-7987
> kinnebergsteve at acmsystems dot com
> 
> 
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by EclipseCon 2004
> Premiere Conference on Open Tools Development and Integration
> See the breadth of Eclipse activity. February 3-5 in Anaheim, CA.
> http://www.eclipsecon.org/osdn
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

__________________________________
Do you Yahoo!?
Yahoo! SiteBuilder - Free web site building tool. Try it!
http://webhosting.yahoo.com/ps/sb/



