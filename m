Subject: Re: image capture and hubs
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030715200132.3336b8a4.billfink@mindspring.com>
References: <LCEIIHMNDMMNBIKJGOEKIEIIDMAA.matt.pujol@lsil.com>
	 <1056039562.6045.7079.camel@stevek> <1058191943.19313.33.camel@dan>
	 <20030715200132.3336b8a4.billfink@mindspring.com>
Message-Id: <1058315373.12833.5.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 15 18:28:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Dan Dennedy <dan@dennedy.org>, mattp@lsil.com, kberg@pobox.com, Daniel.A.Christian@NASA.gov, linux1394-devel@lists.sourceforge.net

On Tue, 2003-07-15 at 17:01, Bill Fink wrote:
> Hi Dan,
> 
> On 14 Jul 2003, Dan Dennedy wrote:
> 
> > On Thu, 2003-06-19 at 12:19, Steve Kinneberg wrote:
> > > I'm wondering if anyone who is experiencing these problems could try
> > > this quick patch.  I don't know if it will really fix anything, but a
> > > quick look at the code makes me think that one type of machine (big
> > > endian or little endian) is sending the PHY packet out byteswapped.
> > 
> > Bill, I recall that you are PPC user. Did you ever test this endian
> > patch? I finally did get my iMac running YDL; however, I am working
> > out-of-town and no longer have access to test it myself. We all would
> > like to get this root node selection business finalized because it has
> > been such a pain for so long.
> 
> IIRC, that patch was a no-op for PPC since PPC is big-endian (if I'm
> thinking about the right patch).  I do still get stuck in a bus reset
> loop if my DV device is powered on when I load the IEEE1394 drivers
> (Rev 966).  If I wait and power on the DV device after the IEEE1394
> drivers have been loaded, then both my SBP2 disk and DV device work
> fine.  It would be really nice to get that fixed.
> 
> 						-Bill

Try SVN version 998 or newer on big endian machines.  I did find an
endian issue reagarding the sending of PHY config packets (all raw
packets for that matter) in ohci1394.c.  The "endian" patch I had sent
previously in this thread did not address the endian issue in the
correct place (nor did it fix the underlying problem at the time).


-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




