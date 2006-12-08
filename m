Message-ID: <4578B8FD.2010100@s5r6.in-berlin.de>
Date: Fri, 08 Dec 2006 01:59:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iSight audio driver + csr1212.c patch
References: <mailman.0.1165452724.10472.linux1394-devel@lists.sourceforge.net>
	<8C871747-EAF5-4619-99C5-DFCD5C84257B@dyne.org>
	<45786F07.80400@s5r6.in-berlin.de>
	<39192834-1633-437A-BF2E-DB81C0A0BA37@dyne.org>
In-Reply-To: <39192834-1633-437A-BF2E-DB81C0A0BA37@dyne.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: xant <xant@dyne.org>
Cc: linux1394-devel@lists.sourceforge.net

xant wrote:
> On Dec 7, 2006, at 8:44 PM, Stefan Richter wrote:
>>> I just scrolled through your code. What are your and other people's
>>> opinion on submitting this driver for mainline Linux? It's less than 900
>>> lines of code, the TODO file is 4 lines. :-)
>>>
> what do you mean exactly?
> 
> The actual TODO on the svn is not aligned yet ...

I mean that your driver looks quite complete.

> I've already done 2 of those taks yesterday and I plan to work again on
> it during next week

Wow. This puts the rest of the IEEE 1394 drivers to shame.

> If you are asking me if I agree submitting it for the mainline linux ,
> sure... I would be pleased of that
> and I will surely give support for bug-fixing, enhancements or aligning
> it to api changes.

This would be very appreciated to make it viable to carry this driver over
a long term.  Especially bug fixes are best done by the author himself,
while API updates are more the responsibility of those who change the APIs
in the first place.

> Please, let me know what I have to do to submit it.

I would say add what you think should be added before submission, if possible
check also whitespace, placement of braces and so on as described in
linux/Documentation/CodingStyle, then place your driver into drivers/ieee1394,
add the necessary entries in Kconfig and Makefile and generate a patch. Also
have a look at Documentation/SubmittingDrivers.

I think it would be appropriate to cross-post the patch to linux1394-devel
and alsa-devel@lists.sourceforge.net

>>>From what I saw from scrolling through your source I wouldn't mind to include
the driver soon. We should be aware though that there could be some bigger
changes within the FireWire driver stack in 2007, if/when Kristian's low and
mid level code is moving in.

Anyway, we will probably hear some more opinions once you posted the submission
patch.
-- 
Stefan Richter
-=====-=-==- ==-- -=---
http://arcgraph.de/sr/



