Subject: Re: Stopping isochronous transmission
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040604215622.2823a448.hugo@hugovil.com>
References: <20040604215622.2823a448.hugo@hugovil.com>
Message-Id: <1086534278.2380.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun  6 08:06:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-06-04 at 21:56, Hugo Villeneuve wrote:
> Hi,
> 
> 	I'm using the new raw iso API to transmit isochronous packets. When I
> want to stop the isochronous transmission, how can I do this? I
> haven't seen a function in libraw1394 for stopping isochronous
> transmission? I have tried raw1394_iso_stop(), but then I canno't
> restart the isochronous transmission after that (I must restart the
> application).

An obvious thing to try is to shutdown and re-init before trying to
restarting.





