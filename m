Subject: Re: DC1394 question
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <bc35c00cd44360c084c27e57fcc3b958@key.net>
References: <bc35c00cd44360c084c27e57fcc3b958@key.net>
Message-Id: <1120761040.31822.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  7 11:33:28 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2005-07-07 at 09:50 -0700, Travis Griggs wrote:
> Does this protocol use the isochronous or asynchronous services? 
> Somebody pinged me noting that they've used the VT3606 (no L) to get 5 
> or 6 worth of camera data at once. If DC1394 uses isoch, then this 
> doesn't make sense based on what I'm seeing. If it uses asynch, then I 
> don't know.

It uses async for control and iso for video data. It makes sense if they
are using a multichannel receive context (not video1394) or using
multiple ports. I think your limitation is on the number of transmit
contexts?






