Message-ID: <487131D0.7020206@s5r6.in-berlin.de>
Date: Sun, 06 Jul 2008 22:57:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Plug dir leak and initialize data structs
References: <200806171207.47258.jwilson@redhat.com>	
	<485806EA.1000600@s5r6.in-berlin.de>
	<27dd34e60807061227l63963cbcr3da0ab6270f7ed5e@mail.gmail.com>
In-Reply-To: <27dd34e60807061227l63963cbcr3da0ab6270f7ed5e@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Tue, Jun 17, 2008 at 11:48 AM, Stefan Richter > Otherwise:  Almost
> perfect.  This gets kino going for me too.
> [...]
>> kino: ieee1394io.cc:1416: bool iec61883Writer::Open(bool): Assertion
>> `m_handle == 0' failed.
>> Aborted
> 
> There was also a change I made a while ago in Kino CVS to work with
> juju. I do not recall if it fixed this problem specifically:
> 
> http://kino.cvs.sourceforge.net/kino/kino/src/ieee1394io.cc?r1=1.58&r2=1.59

I built kino from a CVS checkout and tested it very briefly.  This crash 
does not happen anymore.  Thanks.
-- 
Stefan Richter
-=====-==--- -=== --==-
http://arcgraph.de/sr/



