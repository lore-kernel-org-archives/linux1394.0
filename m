From: Bill Fink <billfink@mindspring.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030519204226.2888ba66.billfink@mindspring.com>
In-Reply-To: <1053368532.5253.3.camel@ha008>
References: <20030517220248.4c40f965.billfink@mindspring.com>
	<1053351323.3223.15.camel@ha008>
	<20030519103448.0192a933.billfink@mindspring.com>
	<1053368532.5253.3.camel@ha008>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 17:43:25 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi Dan,

On 19 May 2003, Dan Dennedy wrote:

> On Mon, 2003-05-19 at 10:34, Bill Fink wrote:
> > 
> > > > But with the new dv1394 driver xine doen't get any input.
> > > 
> > > I just tried with my slightly modified (not in dv1394) rev 810. I will
> > > try the latest version in a little bit....
> 
> OK, I tested with today's revision, and it still works fine for me.
> 
> > Rev 739 of the ieee1394 linux-2.4 branch was the last working rev
> > for me for dv1394.  Revs 740 through 743 wouldn't build and rev 744
> > was broken ("cat dev/ieee1394/dv/host0/NTSC/in" gets no input).
> > Finally a reminder that I'm on a PPC system (oh it's also an SMP
> > system if that would make any difference).
> 
> I have an SMP machine, but I am working out-of-town and am unable to
> test it on SMP until June. There might be an endian issue, but I think
> Ben Collins uses dv1394 on his sparcs.

The weird thing is, that when you originally got the PPCs to work by
byte swapping the DMA programs, the sparcs seemed to work fine either
with or without the byte swapping, so I'm not sure they're a good
test of any endianness issues.

						-Thanks

						-Bill



