Message-ID: <3F26AC57.7060400@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Multi Hardware Issue!
References: <003901c35584$61289740$3572510a@Z8712.wabu.com> <1059488999.845.41.camel@dan>
In-Reply-To: <1059488999.845.41.camel@dan>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 10:46:07 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Mon, 2003-07-28 at 23:49, Yang Chang wrote:
>  > Dear Experts,
>  >
>  > I have a question about Multi 1394 Hardware issue, that is, if I have
>  > several 1394 chips installed in one computer and these chips are the
>  > same. Do I need to load one instance of 1394 device driver for each
>  > chip or I just need to load one instance of device driver and this
>  > device driver could handle several chips at the same time. The reason
>  > why I have this question is that sometimes you need two or more
>  > independant 1394 device to have better performance for your
>  > applications or for bridge function.
> 
> A few of us use two OHCI adapters for testing and in my case for
> development of an application that leverages simulatenous usage
> (http://dv1394d.sf.net). You only load the drivers once; they
> automatically find each instance of hardware. Does this answer your
> questions?

Also, in case this isn't clear <grin>, it is the port parameter in the various APIs which adjusts which card you're talking to.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




