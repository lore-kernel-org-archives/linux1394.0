From: Stephan Linz <linz@mazet.de>
Subject: Re: PCILynx PHY controller support
References: <F6E1228667B6D411BAAA00306E00F2A51619D3@pdc2.nestec.net> <0304040912450D.02225@pcj86.jena.mazet.de> <3E8E0E0C.4010407@ict.tuwien.ac.at>
In-Reply-To: <3E8E0E0C.4010407@ict.tuwien.ac.at>
MIME-Version: 1.0
Message-Id: <0304070745470F.02225@pcj86.jena.mazet.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  6 23:41:07 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Am Samstag,  5. April 2003 00:58 schrieb Manfred Weihs:
> Stephan Linz wrote:
> > As far as I know the struct of PHY registers is vendor independent and
> > specify in one of the IEEE1394 stuff.
>
> In principle yes, they are specified in IEEE 1394 (and a bit adapted in
> 1394a).

I've done my work with 1394a. So I think so.

> But I just took a look into the IEEE 1394 specification. And according
> to this specification the content of the register after the registers
> containing the information about the ports (in case of three ports, this
> is register 6, although the specification says #ports + 0100, but this
> is an obvious mistake) contains the following information:
> ENV (2 bit): Used with enhanced register map. Indicates the type of
> environment (00 = backplane 01 = cable 10, 11 reserved)
> Reg_count (6 bit): Used with enhanced register map. Indicates the number
> of additional registers that follow.

Hmm, It could be that there are some dependent code inside of pcilynx.[ch]. 
The main stuff was made by Andreas. My last look at the code was in 2000, 
(long time ago). To response your arguments I would learn most details of 
IEEE 1394 again. Sorry, I have not time enough to do so.

But if I remember rightly there was a problem with wrong SelfID generation by 
using some different PHYs. It could be you have named it here.

>
> So according to IEEE 1394-1995, there is no information about the
> contender flag and whether the last bus reset was initiated by this phy.
> Nevertheless the data sheet of TSB21LV03A states exactly the register
> content that is assumed in pcilynx.c. So obviously TSB21LV03A is not
> completely compliant to IEEE 1394.
> Therefore if a compliant phy is used (I do not know, which other phys
> are typically used on pcilynx boards) the information about the

Typically PHYs by Texas Instruments, so I think.

> contender bit and initiated reset might be incorrect. Therefore it might
> be better to always set contender to 1 (as it is done in the line
> commented out) and initiated reset to 0. If the number of ports is
> different than 3, the generated selfid might be wrong as well.
>
> But note that this code only affects generation of the own selfid and
> the only problem that could arise is a slightly incorrect topology map.
>
> BTW a 1394a compliant phy would provide information about the contender
> bit in phy reg 4. But in that case we do not generate the own selfid,
> because 1394a compliant phys transfer the own selfid to the attached phy.
>
> I will have a closer look at the problem and try to commit a fix.

I'm glad.




Best Regards.
-- 
Mit freundlichen Gruessen
Stephan Linz



======================================================================
Stephan Linz
Softwareentwicklung

MAZeT GmbH                   Email: mailto:linz@mazet.de
Göschwitzer Str. 32          Tel. : (3641) 2809-55
D-07745 Jena                 Fax  : (3641) 2809-12

Besuchen Sie bitte unsere Web-Seiten: http://www.MAZeT.de
======================================================================



