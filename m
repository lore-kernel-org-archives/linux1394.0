Subject: Re: debugging IEEE1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3DB3E7B1.1050908@mobileye.com>
References: <200210202048.g9KKmObi015973@hirsch.in-berlin.de> 
	<3DB3E7B1.1050908@mobileye.com>
Message-Id: <1035209950.21042.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 07:27:06 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Eyal Bagon <eyal@mobileye.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-21 at 07:40, Eyal Bagon wrote:
> > 
> > All drivers/ieee1394/ of 2.4.19 should compile in 2.4.18, except
> > for video1394 and dv1394.
> 
> I mostly need the video1394 and dv1394 - I need to connect a camera to 
> my system. is there a way to install the new drivers ?
> 
Then I suggest that you just use the old drivers in kernel 2.4.18 if you
are not capable of upgrading to kernel 2.4.19. dv1394 is not necessary
for DV work. Most of the applications still use raw1394 and video1394,
which are known to be reliable for DV or Digital Camera work in kernel
2.4.18.





