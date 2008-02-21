Message-ID: <47BD3F6F.5080401@control.lth.se>
Date: Thu, 21 Feb 2008 10:07:59 +0100
From: Anders Blomdell <anders.blomdell@control.lth.se>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>	<1203446333.28871.8.camel@aries.csail.mit.edu>	<47BC48A1.2010105@control.lth.se>	<47BC51C9.6000102@control.lth.se>	<1203524791.21593.31.camel@pisces.mit.edu>	<47BC5753.9000306@control.lth.se>	<1203528165.21593.47.camel@pisces.mit.edu>	<47BC6E15.9000001@control.lth.se>	<1203532268.8650.7.camel@aries.csail.mit.edu>	<47BC79EE.50907@s5r6.in-berlin.de>
	<47BD33B9.2000502@control.lth.se>
	<47BD3B19.6090002@ipms.fraunhofer.de>
In-Reply-To: <47BD3B19.6090002@ipms.fraunhofer.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Scholles <scholles@ipms.fraunhofer.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Michael Scholles wrote:
> on 21.2.2008 09:18 Anders Blomdell wrote:
> 
> Hello all,
> 
> Some answers from someone who is involved in writing 1394 specs, both at 1394 
> Trade Asociation and IEEE level:
>> Does this mean:
>>   1. There are (possibly different) specifications that IEEE 1394 devices
>>      adhere to.
>>   2. Each system may implement and enforce their own policies.
>>
> IEEE1394 by itself only provides all means to transport data between two nodes 
> on the bus (and some more information). Device specific definitions are part 
> of individual specs, most of them developed by the 1394 Trade Association 
> (sometimes published by other standard bodies for various reasons). If you 
> really want to ruin your day, you might have a look at:
> http://www.1394ta.org/Technology/Specifications/StandardsOrientationV5.0.pdf
> 
> Answer to question 2: not every system, but every device type.
Which was what I feared (and tried to express in possibilty 1, it was not meant
as 2 questions, but more like the 2 possibilities I could think of).

>> Nice and clear summary, where can I find the full specs?
> 
> The full spec of IEEE1394 is copyright by the IEEE and you have to pay for it, 
> unfortunately. Another source is the FireWire System Architecture book (be 
> sure to get the 2nd Edition) by Don Anderson. Device specs are distributed by 
> the 1394TA (free only for members). The IIDC standard, however, is available 
> from Damien's web site.
> 
>> One question related to step 7:
>>
>>   "If re-allocation fails, the streaming must be stopped immediately."
>>
>>   How does one know which device is responsible for streaming on that channel,
>>   and can streaming on any IEEE 1394 device be stopped in a generic way?
>>
> 
> There is no generally accessible list that makes a correlation  between 
> channel numbers and node IDs. The IRM has only the list of all occupied 
> channels. So it's up to every node to follow that rule. In case of IIDC it's 
> even a bit more tricky, because the host makes the allocation and sends 
> information regarding channel number and success of the arbitration to the 
> camera. After a bus reset, the camera immediately re-starts isoch. 
> transmission (which is not completely in the sense of IEEE1394), but that's 
> based on the assumption that re-allocation will succeed, because re-allocation 
> has precedence over new allocations.
This implies that the kernel module either assumes thar re-allocations always
succeed, or that we do the allocations via some pluggable architecture that
knows how to stop isochronous transmission in case reallocation fails, perhaps
some userland process like the 5.x autofs.

> You can stop isoch. streaming by forcing the root node of the bus to stop to 
> send Cycle Start packets, but that's the brute force approach.
> 
> Does that help a little bit?
An aspirin would probably be better :-)

Regards

Anders

-- 
Anders Blomdell                  Email: anders.blomdell@control.lth.se
Department of Automatic Control
Lund University                  Phone:    +46 46 222 4625
P.O. Box 118                     Fax:      +46 46 138118
SE-221 00 Lund, Sweden



