From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: Re: Bandwidth and channel allocation
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <3F20E515.13288.1E0AC9@localhost>
In-reply-to: <1059078860.10107.18.camel@localhost>
References: <1058967196.3693.43.camel@dan>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 24 23:06:03 2003
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On 24 Jul 2003 at 22:34, Arne Caspari wrote:
> Am Mit, 2003-07-23 um 15.33 schrieb Dan Dennedy:
> 
> > BTW, I was never able to figure out exactly how to calculate bandwidth
> > units. A web search revealed DV to use 1800 units IIRC, but I think I
> > reduced it to 1600 to attempt to more reliably allow 3 DV devices
> > allocate bandwidth.
> 
> This confuses me somewhat. I thought that the data payload of a DV
> packet is 488 bytes including CIP headers. So you would have to allocate
> 488 bytes per stream. 

Hello,

according to the 1394 standard bandwidth allocation takes speed independend 
"bandwidth units" not bytes as argument. Luckily, for S400 "bandwidth units" 
are identical to bytes.

> 
> Also I see that linux1394 initially says it has a bandwidth of 0x1333
> but AFAIK there should only be 0x1000 be available on a 400 Mbps link. 
> Who sets this value initially? 
> 
0x1333 = 4915 decimal

4915 Bytes = 393216000Hz (S400) / 8 Bit/Byte / 8000 Cycles * 80% (max. iso. 
bandwidth)

Of course, for one individual packet, its size is limited to 0x1000 (only valid 
for S400).

The node which becomes IRM after a bus reset has to initialize its 
BANDWIDTH_AVAILABLE register with 0x1333 according to the standard.

Regards,
Michael Scholles
-- 
+---+---+-+-+-+-+ +---------------------------------------+
|   |   |_|_|_|_| | Michael Scholles / Fraunhofer IPMS    |
|___|___|_|_|_|_| | Division Director "Electronic Systems"|
|   |   |_|_|_|_| | Grenzstrasse 28; 01109 Dresden/Germany|
|___|___|_|_|_|_| | Phone: +49-(0)351-8823-201            |
|  __        __ | | Fax:   +49-(0)351-8823-266            |
| /_   /_   /_  | | michael.scholles@ipms.fraunhofer.de   |
|/    / /  /_/  | | http://www.ipms.fraunhofer.de         |
+-------+-------+ +---------------------------------------+




