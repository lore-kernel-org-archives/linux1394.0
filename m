Message-ID: <4602A771.5020000@s5r6.in-berlin.de>
Date: Thu, 22 Mar 2007 16:57:37 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Patch: fw-device.h juju stack.
References: <1174422215.7147.7.camel@wombat>
	<59ad55d30703220716i26d57d59t10d1495bfea58e95@mail.gmail.com>
In-Reply-To: <59ad55d30703220716i26d57d59t10d1495bfea58e95@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: marcbutler@fastmail.com.au, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On 3/20/07, Marc Butler <marcbutler@fastmail.com.au> wrote:
>> Adds constants for phy registers. (FIXME: fw-card.c:398)
>> I have tried to be careful: but it is of course prudent to double-check
>> the constants.
> 
> Great, thanks for looking into this.  What I had in mind when I wrote
> the FIXME comments was 1) introduce constants for all the PHY
> registers (which you patch adds) and 2) chase down all the places we
> use integer constants when accessing PHY registers and replace them
> with the new constants.  If you could take a look at 2) too, that'd be
> great.

I concur that the patch which adds #defines should be followed by (or
already include) a patch which actually uses the definitions.

After working a bit more with the existing code in the role of a
maintainer and bug hunter, I came to the viewpoint that no unused
definitions should exist.

>> I thought fw-device.h looked like the most appropriate home.
> 
> Yeah... maybe fw-transaction.h is better, it's the catch-all header
> file at the moment.  I've been pondering just combining fw-device.h,
> fw-topology,h and fw-transaction.h into fw-core.h, which then becomes
> the one-stop header for the in-kernel firewire API.

As an unrelated question: Kristian, do you see a distinction of a
high-level and a low-level API?

We have the distinction in the old stack, although not consequently.
First, there are video1394 and dv1394 which directly hook into ohci1394.
Second, there are some API elements like struct hpsb_host which contain
parts for either API. Generally, the existing stack is a good example to
show both sides of the medal --- the benefits of a layered architecture,
and OTOH the drawbacks (bloat, indirections) of abstractions that were
overdone or have become obsolete.
-- 
Stefan Richter
-=====-=-=== --== =-==-
http://arcgraph.de/sr/



