From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: Kind Attention : IEEE1394 Help needed
References: <20050513091852.13155.qmail@web42405.mail.yahoo.com> <200505131951.47111.matthias@php-site.de> <42860948.7000108@s5r6.in-berlin.de>
In-Reply-To: <42860948.7000108@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200505151654.27641.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 15 07:54:57 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Stefan,

> > You may read the ieee1394 standard you may find it on
> > www.1394ta.org or you could read the Firewire book that
> > is available from O'Reilley.
>
> O'Reilly? I think you mean Don Anderson: FireWire System Architecture,
> published by Addison Wesley. I don't know of any other book about IEEE
> 1394 than this.

Yes, I ment this book. I wasn't sure about the actual title :)

> I recommend to first study the book. If necessary, proceed to the IEEE
> 1394 and 1394a specs then (if you are into low-level stuff) and/or to
> protocol specs from the field of your interest. The 1394 spec is not
> well suited to actually learn something about FireWire, it is not very
> accessibly written.

Sure, but if you start think about ieee1394 this book give probably enough 
input. After that I recommend the ieee1394 standard itself. That is available 
from www.ieee1394ta.org.

> Indeed, much can and should be done in userspace.

Actually, I can't see anything that cann't be done via raw1394 and if not it 
is probably much easier to change this driver framework and provide patches 
as to write a new firewire driver stack.

> > If you indeed want to develop a device driver start reading
> > Allesandro Rubini's "Linux Device Driver" book (O'Reilley too).
> > It's somewhat of a standard book in the field of Linux device
> > driver.
>
> Make sure to get the 3rd edition (Feb 2005) which was updated for Linux
> 2.6. The book is also available under Creative Commons license.

I bought this book. Maybe it was a good idea to support Allessandro Rubini :) 
Here it is available: http://lwn.net/Kernel/LDD3/

with best regards
Matthais



