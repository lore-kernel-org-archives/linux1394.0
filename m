Message-ID: <46C6A213F79E1D4DA73AB018C2CF615813D1E7@deatcsstrmsx03.wins.fb.sony.de>
From: "Tiedemann, Stephen" <tiedemann@sony.de>
Subject: RE: Using libraw1394 with multi-threaded app
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 08:07:10 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Dan Dennedy' <dan@dennedy.org>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

no pending issues for me but the use of handle->buffer
in arm_register looks suspicious.

-stephen

> -----Original Message-----
> From: Dan Dennedy [mailto:dan@dennedy.org]
> Sent: Dienstag, 10. Juni 2003 15:46
> To: Tiedemann, Stephen
> Cc: Linux1394-Devel
> Subject: Re: Using libraw1394 with multi-threaded app
> 
> 
> Thanks, this appears to be a very good idea. I am trying to determine if
> there is anything else that might be a problem for reentrancy. As far as
> you know, is this all that you needed to make your application fully
> re-entrant with respect to libraw1394, or are there pending issues?
> 
> On Tue, 2003-06-10 at 08:47, Tiedemann, Stephen wrote:
> > Hello,
> > 
> > I'm using libraw1394 with a heavily multi-threaded 
> > application and found hints on this reflector that
> > libraw139 is not thread safe (i.e. it was suggested
> > to use multiple raw1394 handles, one per thread).
> > In the source code I found that calls into the 
> > driver make use of a raw1394_request struct that is
> > allocated as part of the raw139 handle, thus clearly
> > prohibiting calls from different threads. However,
> > as the raw1394_request struct is used in the kernel 
> > only during the call, local allocation in function
> > scope eliminates the problem. A patch for this is
> > attached.
> > 
> > -stephen
> > 
> 



