From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [PATCH] ieee1394: raw1394: prevent unloading of low-level driver
Date: Sun, 4 Feb 2007 20:47:38 -0800
References: <tkrat.fe560631766b2677@s5r6.in-berlin.de>
In-Reply-To: <tkrat.fe560631766b2677@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200702042047.39037.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Saturday 03 February 2007 07:48, Stefan Richter wrote:
> Unloading the low-level driver module of a FireWire host can lead to
> all sorts of trouble if a raw1394 userspace client is using the host.
> Just disallow it by incrementing the LLD's module reference count on
> a RAW1394_REQ_SET_CARD write operation.  Decrement it when the file
> is closed.
>
> This feature wouldn't be relevant if "modprobe -r video1394" or
> "modprobe -r dv1394" didn't automatically unload ohci1394 too.
> http://bugzilla.kernel.org/show_bug.cgi?id=7701
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
Signed-off-by: Dan Dennedy <dan@dennedy.org>



