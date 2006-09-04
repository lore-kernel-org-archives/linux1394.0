Message-ID: <44FC8528.2050207@s5r6.in-berlin.de>
Date: Mon, 04 Sep 2006 21:57:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394 crash
References: <44EE48C7.6050604@pobox.com> <44FBE0F5.8030203@s5r6.in-berlin.de>
	<44FC7B81.5050308@pobox.com>
In-Reply-To: <44FC7B81.5050308@pobox.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brian White <bcwhite@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

Brian White wrote:
> It's not more-or-less, though.  It's effectively dead.  Absolutely
> nothing works except a hard reset.

Well, it still does print something to the screen... ;-/

> You're right that you can't do much
> against problematic hardware (except disable the interrupt, I guess) but
> since it happened on three different machines with two different
> firewire cards... is it hardware?

It's the OHCI chip which has its self ID buffer filled with junk and
continuously generates interrupts; perhaps selfID-received interrupts.
And then there is our software which continues to serve these interrupts
and to check the selfID buffer, only to find junk.

I am a little surprised too that both cards continue even after the
defective device was pulled out. I will think about what could be done
to safeguard against such things.
-- 
Stefan Richter
-=====-=-==- =--= --=--
http://arcgraph.de/sr/



