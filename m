Message-ID: <3DB96D1C.6070203@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: problems with rawiso api
References: <20021022014317.GH536@phunnypharm.org> <3DB58741.7040809@keyww.com> <20021022143023.A8080@morpheus> <3DB5AB07.2000309@keyww.com> <20021022173438.B8418@morpheus> <3DB5D259.2000008@keyww.com> <20021022192527.A8632@morpheus> <3DB6D62E.6010903@keyww.com> <20021023155206.C10268@morpheus> <3DB897F4.6030801@keyww.com> <20021024235932.A13312@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 09:12:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Travis Griggs (tgriggs@keyww.com) wrote:
>  > raw1394_iso_recv_start: Innapropriate ioctl for device
>  > (or ..._xmit_start for the other one, but some error)
> 
> Did you compile and load the ieee1394 modules from the rawiso branch?
> Looks like the running kernel doesn't know about rawiso...

I'm pretty sure that I did, given that I had to go through the 
experience of getting the version mangling stuff to match my current 
kernel. But who really knows I guess. :( Is there a way to query a 
module version... to see if you've really got the one you think you do 
in there?

> 
> Hate to drop this on you, but I'm just about to commit an API change
> to libraw1394-rawiso =)... The new API is much simpler and hides a lot
> of the complexity of managing the ringbuffer. This should be the last
> change for a while however, I'm trying to get rawiso merged into the
> trunk ASAP.

That's fine. That would be nice to have it on the trunk. When you say 
"about", do you mean later today or, in a couple of days, or...?

> 
> I will provide revised example code and documentation for the new API
> ASAP...
> 
> Regards,
> Dan
> 



-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




