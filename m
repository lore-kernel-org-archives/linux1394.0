From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: isochronous bandwith
Message-ID: <NDBBLGIKBJENLAMOLFHGGEGKBPAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <3EB16F44.4060008@nospam.saturnine.org.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 14:10:16 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
   One thing to watch would be max packet sizes. At S400 the 1394a spec
limits you to 4096 byte packets 8000 times per second. That would work out
to 262,144,00 bits/Second.

   I think Mattias suggests he's willing to stray outside of the standard
1394 spec. If he did, and assuming his hardware will allow him to transfer
larger packets, he could get pretty close transferring something like 6K
packets.

   He's obviously never get all the way there since he must leave room for
Cycle Start packets and a couple of gaps to allow the Cycle start to occur.
Technically he probably does need to leave some room for Async packets, but
not necessarily 20%. That's informative in the spec, not normative. (I
believe)

   Other people I've talked to have played with this off and on over the
years and run into hardware issues like FIFO depths and PCI misoperation,
but in a limited configuration it can be made to operate sometimes.

Cheers,
Mark

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Paul
> Black
> Sent: Thursday, May 01, 2003 12:02 PM
> To: linux1394-devel@lists.sourceforge.net
> Subject: Re: isochronous bandwith
>
>
> Matthias Wenzel wrote:
> > Hi,
> >
> > 1)
> > Could anyone confirm whether it is possible to transmit the full 400
> > Mbps in isochronous transfer mode.
>
> With 1394, you're supposed to reserve bandwidth with the IRM. The
> maximum amount of bandwidth that can be reserved through the IRM
> corresponds to 80% of the full bus rate. I.e. iso bandwidth is 320 Mbps.
> The 20% is so that there is always some async bandwidth available for
> control of iso activity.
>
> As to whether any parts of the system will actually stop you reaching
> 400 Mbps: I doubt if the hardware will otherwise you will not be able to
> max out a 1394b bus. I don't know enough about the Linux side of things
> to say if that will be an issue.
>
> Paul
>
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





