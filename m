Subject: Re: dvgrab stops working after some time.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1042632832.1611.17.camel@x30>
References: <1042632832.1611.17.camel@x30>
Message-Id: <1042769712.779.33.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 16 18:27:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: q@nupi.com
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-01-15 at 07:13, q@nupi.com wrote:
> Hi,
> 
> i have a Adaptect FireConnect AFW-1430(CardBus), 
> using the modules from 2.4.20 or the latest svn checkout the cards works
> fine for about 10 minutes, capturing images from a DV-Cam. but than the
> image is suddenly broken; with strange green pixels in it. the only way
> to get the image back, ist to remove and insert the modules raw1394 and
> ohci1394. than all is fine for some minutes.
> switching on the debug option in the kernel revealed nothing special 
> in that moment. any ideas?

I work a lot in the DV space, and I have not heard many problems like
this. If you are using dvgrab in raw format, and if you drop a single
1394 iso packet, then the dv frames become fouled and misaligned. You
can detect this by viewing the output of dmesg after a capture attempt.
This problem is being fixed in the next dvgrab (or at least my version
that I sent to the dvgrab maintainer). It is also fixed in Kino.
However, capturing to AVI with dvgrab does not exhibit the same problem.
Another new alternative is the dv1394 module. 





