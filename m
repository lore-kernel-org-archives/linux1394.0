Message-ID: <3E8E0E0C.4010407@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: PCILynx PHY controller support
References: <F6E1228667B6D411BAAA00306E00F2A51619D3@pdc2.nestec.net> <0304040912450D.02225@pcj86.jena.mazet.de>
In-Reply-To: <0304040912450D.02225@pcj86.jena.mazet.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  4 15:00:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Stephan Linz wrote:
> As far as I know the struct of PHY registers is vendor independent and 
> specify in one of the IEEE1394 stuff.

In principle yes, they are specified in IEEE 1394 (and a bit adapted in 
1394a).
But I just took a look into the IEEE 1394 specification. And according 
to this specification the content of the register after the registers 
containing the information about the ports (in case of three ports, this 
is register 6, although the specification says #ports + 0100, but this 
is an obvious mistake) contains the following information:
ENV (2 bit): Used with enhanced register map. Indicates the type of 
environment (00 = backplane 01 = cable 10, 11 reserved)
Reg_count (6 bit): Used with enhanced register map. Indicates the number 
of additional registers that follow.

So according to IEEE 1394-1995, there is no information about the 
contender flag and whether the last bus reset was initiated by this phy.
Nevertheless the data sheet of TSB21LV03A states exactly the register 
content that is assumed in pcilynx.c. So obviously TSB21LV03A is not 
completely compliant to IEEE 1394.
Therefore if a compliant phy is used (I do not know, which other phys 
are typically used on pcilynx boards) the information about the 
contender bit and initiated reset might be incorrect. Therefore it might 
be better to always set contender to 1 (as it is done in the line 
commented out) and initiated reset to 0. If the number of ports is 
different than 3, the generated selfid might be wrong as well.

But note that this code only affects generation of the own selfid and 
the only problem that could arise is a slightly incorrect topology map.

BTW a 1394a compliant phy would provide information about the contender 
bit in phy reg 4. But in that case we do not generate the own selfid, 
because 1394a compliant phys transfer the own selfid to the attached phy.

I will have a closer look at the problem and try to commit a fix.

Manfred




