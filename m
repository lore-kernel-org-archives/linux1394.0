In-Reply-To: <20070202170006812.00000003564@rodal>
References: <20070202170006812.00000003564@rodal>
Mime-Version: 1.0 (Apple Message framework v752.2)
Message-Id: <77A8C181-E7C6-42A7-A560-B02E351F21AD@cmediacorp.com>
From: Robert Hailey <robert@cmediacorp.com>
Subject: Re: raw1394 recv minimal example ?
Date: Fri, 2 Feb 2007 10:09:05 -0600
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nicolas Turro <Nicolas.Turro@inrialpes.fr>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net


On Feb 2, 2007, at 10:00 AM, Nicolas Turro wrote:

> Hi, i am trying to use raw1394 to recv packets from a camera, but  
> cannot get anything. Is there a minimal example somewhere ?
>
> Here is my attempt :
> [...]
>   status = raw1394_iso_recv_init (raw1394_h,isoHandler ,10, 4096,  
> 0,RAW1394_DMA_BUFFERFILL, -1);
> [...]
> isoHandler is never called... :(
>
> Any ideas ?
>
> Nicolas

In my experience, unless a CMP connection is made on a different  
channel, firewire devices broadcast there video on channel 63, it  
appears that you are listening on channel 0.

--
Robert Hailey





