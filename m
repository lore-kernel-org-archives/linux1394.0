Subject: Re: IEEE1394: Video1394 and ohci driver
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <s2b44d71.010@EMAIL>
References: <s2b44d71.010@EMAIL>
Message-Id: <1119112273.6767.10.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 18 09:32:09 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Prashant M Alange <alangemp@myw.ltindia.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2005-06-18 at 16:35 +0530, Prashant M Alange wrote:
> Thanks Steve for your inputs and time.
>  
> My requirement in this project is to receive isochronous packets.
> In your coldfire project, have you used this driver for receiving
> isochronous packets?

A significant portion of the rawiso API is used for asynchronous stream
packets as used by eth1394, which was the project I was working on.
However, an actual isochronous stream, where data packets are coming
8000 times per second has not been tested.  As I stated before, with
this chip, each packet received generates an interrupt.  The amount of
processing that the 1394 core stack does for each interrupt is not
insignificant.  I doubt that the ColdFire processor we were using would
be able to handle even a low bandwidth audio stream.  The GP2-Lynx chip
is not well suited for general purpose environments like Linux.


>  
> Thanks again,
> Prashant
> 

-- 
Steve Kinneberg





