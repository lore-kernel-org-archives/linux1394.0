Subject: RE: image capture and hubs
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1056039562.6045.7079.camel@stevek>
References: <LCEIIHMNDMMNBIKJGOEKIEIIDMAA.matt.pujol@lsil.com>
	 <1056039562.6045.7079.camel@stevek>
Message-Id: <1058191943.19313.33.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 15 15:25:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Matt Pujol <mattp@lsil.com>, Steve Kinneberg <kberg@pobox.com>, Bill Fink <billfink@mindspring.com>, Daniel.A.Christian@NASA.gov, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-19 at 12:19, Steve Kinneberg wrote:
> I'm wondering if anyone who is experiencing these problems could try
> this quick patch.  I don't know if it will really fix anything, but a
> quick look at the code makes me think that one type of machine (big
> endian or little endian) is sending the PHY packet out byteswapped.

Bill, I recall that you are PPC user. Did you ever test this endian
patch? I finally did get my iMac running YDL; however, I am working
out-of-town and no longer have access to test it myself. We all would
like to get this root node selection business finalized because it has
been such a pain for so long.






