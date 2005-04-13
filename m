Subject: Re: Camera Syncronization
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <Pine.LNX.4.58.0502241403000.11566@wormwood.cs.yorku.ca>
References: <Pine.LNX.4.58.0502241403000.11566@wormwood.cs.yorku.ca>
Message-Id: <1113452143.3449.80.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 13 21:19:44 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Andrew,

On Thu, 2005-02-24 at 14:03 -0500, Andrew Hogue wrote:
> Hi All,
> 
> I was just wondering what methods or ideas people have about testing
> synchronization between firewire cameras.
> 
> i.e. how can you estimate the temporal difference between captured frames
> with multiple cams.

This is an interesting question. We usually try to sync cameras but I
wonder how one could check with software that they are indeed sync'ed.

One hardware-oriented possibility is to use an external device. I
recommend multiple LED bar-graphs: one for each digit. 7-seg displays
are sometimes multiplexed and difficult to read. This is not a software
solution but as it is recorded on the image you're really sure about
what you get.

I used this before and it works well. Best of all, it works with any
camera of any kind (except maybe of the rolling shutter type) and with
any OS ;-)

Damien

> Thanks for any advice,
> 
> -- Andrew
> 
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 
-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, Nara Institute of Science and Technology
 V_/_  http://chihara.aist-nara.ac.jp/





