Subject: Re: Digital camera
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <5586DDC4D6DEF04CA34515FCDA8B718CCD12@ntexchange.fillfactory.com>
References: <5586DDC4D6DEF04CA34515FCDA8B718CCD12@ntexchange.fillfactory.com>
Message-Id: <1059488748.845.37.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 07:27:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Willems <Pieter.Willems@FillFactory.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2003-07-29 at 07:47, Pieter Willems wrote:
> Hello,
> 
> I have kind of a global question for this group. But let me first
> explain a bit what I am doing here.
> 
> I'm using an embedded linux to control a digital camera that is being
> developed. I would like to use the ieee1394 capabilities of linux to
> transport the images from the camra to a pc. But it is vital that when I

Is this more like an IIDC Digital Camera or a still photo camera?

> decide to transport an image, the ENTIRE image is being transmitted (I
> can not afford to loose one or more pixels/lines). This kind of
> criterium rules out isochronous transfers because there is no way you
> are sure all data will be received.

True, but you could add some header to the payload or use the DBC
(continuity) field to check for errors and the app could then request
another transfer if needed. I find iso transfer dropouts rare.

> I was wondering what kind of transmitting mode I should use. Would it be
> smart to use sbp2 and see the camera memory as some kind of disk? Or
> what kind of approach do you suggest?

I have heard of two professional digital still cameras with 1394. I
think they both provide sbp2. Another option to consider may be our
eth1394 driver to provide samba, ftp, and even http access.






