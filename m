Message-ID: <3E1DB557.8040300@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: multiget/satget not working with latest revs?
References: <3E1C9CC8.1030401@keyww.com> <3E1CAB25.20806@maasdigital.com> <3E1CAFEA.6050708@keyww.com> <20030108225017.A22328@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 09:47:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Travis Griggs (tgriggs@keyww.com) wrote:
>  > Hey BTW, would it make sense to just include this patch in the ieee
>  > code tree?
> 
> I tried yesterday :), but we ran into a problem... The patch disables
> the old isochronous API and replaces it with the new one. But nobody
> has written support for the new API on PCILynx cards (the other kind
> of 1394 card we have a driver for). I thought nobody was doing
> isochronous work on PCILynx, but it turns out Manfred Weihs needs this
> capability.
> 
> So, we are kind of stuck waiting for PCILynx to catch up. In the short
> term, I can add emulation code to ohci1394 that supports the old API
> on top of the new one. This would get multichannel reception working,
> but it wouldn't free up the transmission context. (I am hoping to get
> around to this in the next few days, but work is pretty busy at the
> moment)
> 
> In short, multichannel reception is likely to be working soon, but
> freeing up the last transmission context will have to wait until we
> get the PCILynx driver updated to the new API. And, I have to make
> sure Manfred is OK with the design of the new API. (if I see more
> pressure in the direction of a blocking-write() API, I may need to
> think about offering one :)

Sorry, I was less than clear. :) I meant, just put the 
multi-enable2.patch file in with the other files, so that when does a 
svn co/up, one gets that file in amongst the other files and can apply 
as appropriate.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




