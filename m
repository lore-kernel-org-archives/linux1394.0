From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Digital camera
Message-ID: <20030729132929.GA21425@localhost>
References: <5586DDC4D6DEF04CA34515FCDA8B718CCD12@ntexchange.fillfactory.com>
Mime-Version: 1.0
In-Reply-To: <5586DDC4D6DEF04CA34515FCDA8B718CCD12@ntexchange.fillfactory.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 07:51:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from Pieter Willems (Pieter.Willems@FillFactory.com):

> Hello,
> 
> I have kind of a global question for this group. But let me first
> explain a bit what I am doing here.
> 
> I'm using an embedded linux to control a digital camera that is being
> developed. I would like to use the ieee1394 capabilities of linux to
> transport the images from the camra to a pc. But it is vital that when I
> decide to transport an image, the ENTIRE image is being transmitted (I
> can not afford to loose one or more pixels/lines). This kind of
> criterium rules out isochronous transfers because there is no way you
> are sure all data will be received.

You should know how much data the camera is going to send. So you could 
check how much data you received - so you do see whether data is missing. 

As you have the image in memory - you could issue a retransmission of the 
image in this case. 

DCAM also knows of image stored on cameras and has special functionality 
for this. 

  -Arne





