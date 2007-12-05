Message-ID: <4755F8FA.2090602@s5r6.in-berlin.de>
Date: Wed, 05 Dec 2007 02:03:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
	<4755C9F7.6090700@s5r6.in-berlin.de>
In-Reply-To: <4755C9F7.6090700@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> After that I wanted to test the other cards
> with the old drivers again on the i586 box.  But no matter which card I
> chose, I always got
> 
>> Error: camera is already streaming, aborting ISO channel allocation...

Never mind.  There is a sophisticated sequence in which coriander's
buttons need to be pushed.  Then it works with all the cards of my i586
test machine with the old drivers.

The new drivers on the other hand can be sent into kernel panic by a
wrong sequence of actions in coriander.  Attempting to start a stream,
then switching to the status tab, started a series of bus resets, then
the PC locked up.
-- 
Stefan Richter
-=====-=-=== ==-- --=-=
http://arcgraph.de/sr/



