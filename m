Subject: OHCI and "unsolicited response packet received"
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1075167674.6862.346.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 26 18:33:30 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I think I've found a particularly unpleasant bug in TI's TSB12LV26 OHCI
chip.  What I've found is that if a response packet is sufficiently
close to its associated request packet, that the TSB12LV26 will generate
and interrupt for the response packet, then generate another interrupt
for the request's ack packet after the response packet interrupt.

Below is an excerpt from logging of my test code:

1:channel_lock_req(): ch lk rq: ch: 0    nodeid: ffc7    tlabel: 2f
                        arg: fffffffeffffffff
                       data: 7ffffffeffffffff
2:ieee1394: tlabel recv'd: 2f   (ohci int cnt: 419)
3:ieee1394: unsolicited response packet received - no tlabel match: 2f
             (ohci int cnt: 419)
4:ieee1394: tlabel sent: 2f    (ohci int cnt: 421)

In the above excerpt, line 1 is printed just prior to calling
hpsb_send_packet().  "ohci int cnt" is just a counter that is
incremented each time the ohci interrupt handler runs.  You'll notice
that in lines 2 and 3 that the response packet is handled in the
interrupt prior to interrupt returning the ack code.

Looking at the packets captured on a FireWire snooper, I can plainly see
that the lock request goes out and a response (indicating successful
update) is sent immediately after the request.

This can be triggered every single time I run my code.

If anybody has any suggestions as to how to handle this in software, I'd
greatly appreciate it.  Changing "cards" is not an option, this is on an
embedded system with custom hardware.

Thanks,
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





