Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <1119474269.10185.20.camel@kino.dennedy.org>
References: <f3cb67fb75f7331c3fe340244a181032@key.net> <1119291019.4917.27.camel@kino.dennedy.org> <1119474269.10185.20.camel@kino.dennedy.org>
Message-Id: <6f67d19e4145721ff595935b980fc5e4@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: xmit isoch hangs
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 22 14:42:01 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Jun 22, 2005, at 14:04, Dan Dennedy wrote:

> I think I reproduced it using very small buffer size on dv 
> transmission.
> I believe the fix is the following, in
> libraw1394/src/iso.c:_raw1394_iso_xmit_queue_packets(), locate the 
> line:
> 	while(stat->n_packets > 0) {
> change it to:
> 	while(stat->n_packets > 1) {
>

Thanks for looking at this Dan. I'm building and getting ready to try 
this right now. Some thoughts while that's getting set up.

There's two instances of that pattern, one in the xmit_queue and one in 
the recv_queue. Is it odd that they while() to different stop 
conditions?

Also, there's a bit (11) in the iso transmit control register which the 
driver checks (about line #2355 of ohci1394.c). This bit's the "dead" 
bit which the card uses to indicate fatal error. And the message shows 
up in dmesg. We see this sometimes, but not with every hang. I've 
noticed that as we repeatedly attempt to recover from a stalled send, 
that eventually it just all seems to die (i.e. no amount of recovery 
works any more). I see this value in my logs at about the same time as 
I get into that state. What I'm curious about... which did you see when 
you got a failure with the above? Did you see this particular error in 
the log, or just that the xmit stalled/timeout?

Thanks.

--
Travis Griggs
Objologist
"Conference calls: the appearance of doing work without the substance 
thereof" -- Bruce Boyer


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




