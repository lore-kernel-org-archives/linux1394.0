Message-ID: <3E663A9B.9090701@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Isochronous resource manager interoperability
References: <3E65ACB7.5070209@animats.com> <1046884439.1703.154.camel@stevek> <20030305125020.A8497@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 09:58:15 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
>  > Also, from what I can tell, it is up to the user space applications
>  > under Linux to allocate the requisite resources properly as that is
>  > the responsibility of the protocol involved.  Maybe the guys on the
>  > audio/video stuff can correct me here.
> 
> Yes, we are just beginning to support this. The current code plays
> fast and loose with isochronous resource allocation (most drivers just
> start chatting without allocating anything)... When we solidify
> support (soon) it will be done in user-space. Either in libiec61883,
> or in libraw1394 (isochronous resource allocation is not specific to
> 61883, right?).

No, it is not. Some of our local sparkies have asked me what we're doing 
about this. And we are definitely not 61883, because I don't even know 
what that is.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




