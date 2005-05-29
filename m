Message-ID: <42999FF4.8050806@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PL3507 and testing Al Viro's patch
References: <46a038f9050528042830d7d535@mail.gmail.com>
In-Reply-To: <46a038f9050528042830d7d535@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 29 03:58:09 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Martin Langhoff wrote:
> Using serialize_io=1 and force_inquiry_hack=1 makes it significantly
> better [...]  but queries about the partition fail, and we end up
> with "device offlined".

Two more comments:

1.) Depending on the firmware of the SBP-2 bridge, the 
force_inquiry_hack is either strictly required or it is superfluous. 
_If_ it is really required for the device in question, we can add the 
devices firmware revision to sbp2's list of faulty devices. If this hack 
is required, a consistent error message regarding a failed inquiry 
should be logged if the parameter is not applied. Or at least that's 
what happened under Linux 2.4; I haven't checked how Linux 2.6 logs it. 
Thus you should be able to determine whether you need the parameter or not.

The force_inquiry_hack influences how the SCSI inquiry command is passed 
down to the device. AFAIU, Al Viro's patch addresses similar issues. I 
have not yet taken the time to look how the patch affects the inquiry. 
(I possess one device which requires the inquiry hack.)

2.) Similar to force_inquiry_hack, the serialize_io parameter is meant 
for interoperation with some faulty firmwares. However it became evident 
that this parameter may also mask bugs in the drivers. Some time ago 
there were one or two driver revisions at which this parameter "fixed" 
the driver --- absolutely, not gradually like you wrote. Is your 
assessment that serialize_io=1 improves the situation based on repeated 
tests or may it have been mere coincidence?
-- 
Stefan Richter
-=====-=-=-= -=-= ===-=
http://arcgraph.de/sr/



