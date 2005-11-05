Message-ID: <436CB5BF.8060101@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: FWmem device
References: <1130793413.5990.3.camel@localhost.localdomain>	 <43669CF8.6000000@s5r6.in-berlin.de>	 <1130800377.6513.7.camel@localhost.localdomain>	 <4367E55A.4050605@s5r6.in-berlin.de>	 <1130888270.6745.4.camel@localhost.localdomain>	 <436BADE7.4070900@s5r6.in-berlin.de> <1131187377.5931.8.camel@localhost.localdomain>
In-Reply-To: <1131187377.5931.8.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  5 05:41:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: d-fence@swing.be

Christophe Monniez wrote:
> So, it should work with any operating system on the remote node ?
> That's what I understound at my first reading of "all your memory are
> belong to us". But I tried against a linux and after that against a
> WinXP. It worked for Linux and not for WinXP.
> So it seems that the remote OS have some role to play ?!

Whether you can access remote memory this way or not depends on how the 
remote OS does (or does not) initialize the OHCI chip's registers which 
control physical DMA. The chip may filter requests based on FireWire 
node IDs and on memory address range, although not very flexibly.
-- 
Stefan Richter
-=====-=-=-= =-== --=-=
http://arcgraph.de/sr/



