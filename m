Message-ID: <45C363C3.3060007@joow.be>
Date: Fri, 02 Feb 2007 17:16:03 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: raw1394 recv minimal example ?
References: <20070202170006812.00000003564@rodal>
In-Reply-To: <20070202170006812.00000003564@rodal>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nicolas Turro <Nicolas.Turro@inrialpes.fr>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Nicolas Turro wrote:
> Hi, i am trying to use raw1394 to recv packets from a camera, but cannot get anything. Is there a minimal example somewhere ?
Try the file attached to this message:
http://marc2.theaimsgroup.com/?l=linux1394-devel&m=112259294631095&w=2

this attachment being:
http://marc2.theaimsgroup.com/?l=linux1394-devel&m=112259294631095&q=p3

> 
> Here is my attempt :
> 
[...]
> 
>   status = raw1394_iso_recv_init (raw1394_h,isoHandler ,10, 4096, 0,RAW1394_DMA_BUFFERFILL, -1);

You have to specify more than 300 buffers for ISO receive to work. I 
don't know why that is, but it is the case. This doesn't really matter 
though, as the packets are delivered as soon as possible. Try 400 buffers.

Greets,

Pieter



