Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV
	streams
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030519103448.0192a933.billfink@mindspring.com>
References: <20030517220248.4c40f965.billfink@mindspring.com>
	 <1053351323.3223.15.camel@ha008>
	 <20030519103448.0192a933.billfink@mindspring.com>
Message-Id: <1053368532.5253.3.camel@ha008>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 11:24:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2003-05-19 at 10:34, Bill Fink wrote:
> Hi Dan,
> 
> On 19 May 2003, Dan Dennedy wrote:
> 
> > On Sat, 2003-05-17 at 22:02, Bill Fink wrote:
> > > I decided to try out the latest 2.4 ieee1394 code, so pulled down
> > > a tarball today of branches/linux-2.4 and built it, and then discovered
> > > that xine no longer works with the new dv1394 driver for viewing
> > > "live" DV streams.  I used to be able to do this by:
> > > 
> > > 	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv
> > 
> > Bill, this method has never worked for me. It only works if I 
> > cat dev/ieee1394/dv/host0/NTSC/in | xine stdin://#demux:rawdv
> 
> There's a bug in the latest xine.  After doing the
> "xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv", you
> then have to pause and resume the stream.

OK, that resolves the problem for only some duration for me. After a
while, it hangs again. The piping technique is very reliable on the
other hand.

>  Unfortunately
> "cat dev/ieee1394/dv/host0/NTSC/in" doesn't work either so
> that alternative isn't an option for me.
> 
> > > But with the new dv1394 driver xine doen't get any input.
> > 
> > I just tried with my slightly modified (not in dv1394) rev 810. I will
> > try the latest version in a little bit....

OK, I tested with today's revision, and it still works fine for me.

> Rev 739 of the ieee1394 linux-2.4 branch was the last working rev
> for me for dv1394.  Revs 740 through 743 wouldn't build and rev 744
> was broken ("cat dev/ieee1394/dv/host0/NTSC/in" gets no input).
> Finally a reminder that I'm on a PPC system (oh it's also an SMP
> system if that would make any difference).

I have an SMP machine, but I am working out-of-town and am unable to
test it on SMP until June. There might be an endian issue, but I think
Ben Collins uses dv1394 on his sparcs.





