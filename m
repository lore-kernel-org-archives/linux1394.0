Subject: Re: how to do async
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3EEE2ADC.8000702@keyww.com>
References: <3EEE2ADC.8000702@keyww.com>
Message-Id: <1055973332.2581.7.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 14:57:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-06-16 at 16:38, Travis Griggs wrote:
> I know there are some nice little example programs out there of doing
> isoc communications, because Dan and I wrote them :) Is there some
> equivalents for async? For isoc, there is a generic library (libraw),
> is there a generic api for the async stuff. I need to xmit on, an
> arbitrary basis, 4MB chunks of data between two devices.

libraw1394 is the primary lib for async. You can read and write
addresses and use FCP (function control protocol). libdc1394 is a good
example of reading and writing to addresses for camera control.
libavc1394 is a good example of FCP for tape transport control. Then,
there is the somewhat new ARM (address range mapping) to allow your
device to be read and written. Again, there is an example of the use of
ARM in libavc1394 CVS ONLY. I can not think of an example off the top of
my head that implements a generic data transfer. Some folks recently
posting to the list are using the ARM feature for that. At this point,
though, it appears eth1394 is quite usable and then you can just use
regular socket communications to transfer your data.






