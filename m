From: Bill Fink <billfink@mindspring.com>
Subject: Re: image capture and hubs
Message-Id: <20030715200132.3336b8a4.billfink@mindspring.com>
In-Reply-To: <1058191943.19313.33.camel@dan>
References: <LCEIIHMNDMMNBIKJGOEKIEIIDMAA.matt.pujol@lsil.com>
	<1056039562.6045.7079.camel@stevek>
	<1058191943.19313.33.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 15 17:02:09 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: kinnebergsteve@acmsystems.com, mattp@lsil.com, kberg@pobox.com, Daniel.A.Christian@NASA.gov, linux1394-devel@lists.sourceforge.net

Hi Dan,

On 14 Jul 2003, Dan Dennedy wrote:

> On Thu, 2003-06-19 at 12:19, Steve Kinneberg wrote:
> > I'm wondering if anyone who is experiencing these problems could try
> > this quick patch.  I don't know if it will really fix anything, but a
> > quick look at the code makes me think that one type of machine (big
> > endian or little endian) is sending the PHY packet out byteswapped.
> 
> Bill, I recall that you are PPC user. Did you ever test this endian
> patch? I finally did get my iMac running YDL; however, I am working
> out-of-town and no longer have access to test it myself. We all would
> like to get this root node selection business finalized because it has
> been such a pain for so long.

IIRC, that patch was a no-op for PPC since PPC is big-endian (if I'm
thinking about the right patch).  I do still get stuck in a bus reset
loop if my DV device is powered on when I load the IEEE1394 drivers
(Rev 966).  If I wait and power on the DV device after the IEEE1394
drivers have been loaded, then both my SBP2 disk and DV device work
fine.  It would be really nice to get that fixed.

						-Bill



