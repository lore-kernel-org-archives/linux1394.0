Message-ID: <3E1C9E37.40109@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Did anybody ever test the benchmark of 1394 ?
References: <PDEJKPHHEKKNFMMLJABMAELLCAAA.yongyu.ee@polyu.edu.hk> <3E1C9011.3090008@keyww.com> <20030108164214.A21495@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 13:56:13 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> * Travis Griggs (tgriggs@keyww.com) wrote:
>  > Personally, using satsend and satget, I have not been able to get
>  > above about 11MB/s before things just stop.
> 
> I can get 38 MBytes/sec with
> 
> ./satsend --speed 400 --channels 2 --packet 2500
> 
> (granted I haven't tried receiving that much data on the same machine
> at the same time)
> 
> Are you having problems with dropped packets on slower hardware?

I rarely get dropped packets, but they do occur in some cases. 
Sometimes, _but not always_, they occur right before the infinite block. 
How much difference can card vendor make? These two cards are like 2 
years old and were pretty low budg.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




