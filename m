Subject: Re: Patch: single framebuffer in video1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <OF5008760D.5E6C7A91-ONC1256FA4.00330BD5-C1256FA4.0033C6BB@philips.com>
References: <OF5008760D.5E6C7A91-ONC1256FA4.00330BD5-C1256FA4.0033C6BB@philips.com>
Message-Id: <1108053549.31143.59.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 10 12:39:56 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: markus.tavenrath@philips.com
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2005-02-10 at 10:24 +0100, markus.tavenrath@philips.com wrote:
> 
> Hi, 
> 
> the following patch makes it possible to use only a single buffer
> (instead of at least 3 for stable transmission) when using video1394
> driver. I've tested receiving 
> images but I do not have hardware to test sending images.  Is anyone
> interessted in testing the sender part? 

I am not aware of any application using the transmission part of
video1394 except for dvconnect (and maybe Cinelerra?). And DV
transmission is now 2 generations beyond the kludge that uses video1394.
In fact, I am in favor of scrapping the transmission side of video1394
so we do not have to maintain it. In the context of rawiso, the only
reason we are willing to maintain video1394 is to support digital camera
reception because rawiso has not been proven capable of supporting the
same feature set.

I will test your patch because it can be very useful to digital camera
users interested in low latency. However, please be patient :-)





