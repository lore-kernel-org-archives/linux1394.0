Message-ID: <3E5FF78B.4000103@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: What happened to raw1394_iso_xmit_init?!?!
References: <3E5EA4BB.7020507@keyww.com> <20030228010432.A26467@morpheus> <3E5F917C.5090407@keyww.com> <20030228170509.GZ21100@phunnypharm.org> <3E5F98E5.2040303@keyww.com> <1046470590.2042.11.camel@kino.dennedy.org> <20030228183007.A28169@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 15:59:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
>  > The current release version of libraw1394 0.9 works on the linux-2.4
>  > branch; you just don't get to play with any new features.
> 
> Correct. Libraw will work fine, except if you try to call rawiso it will
> say "ioctl not supported" or something.
> 
>  > You'll have to use a revision of libraw1394 from Subversion prior to
>  > the rawiso merge in order to use the Manfred Weihs stuff like
>  > configROM modifications and address range-mapping.
> 
> Why is this? Did rawiso break Manfred's code? Or was it just never
> merged into libraw trunk?
> 
>  > To use rawiso on kernel 2.4, you need to grab an old revision of
>  > ieee1394/trunk prior to many kernel 2.5 changes and possibly revert
>  > some, or you have to backport the rawiso code to the linux-2.4
>  > branch.
> 
> Yes, to get rawiso on 2.4 you either have to use an older rev of the
> trunk, or hack the current rev. I am working to resolve this ASAP.

I'd be fine using an older version for now, it worked before. I just 
don't know how to determine what versions to step back to. I didn't keep 
track of "the last known working versions". And I don't know how to get 
the web interface to svn to tell me. :(

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




