From: Stephan Linz <linz@mazet.de>
Subject: Re: PCILynx PHY controller support
References: <F6E1228667B6D411BAAA00306E00F2A51619D3@pdc2.nestec.net>
In-Reply-To: <F6E1228667B6D411BAAA00306E00F2A51619D3@pdc2.nestec.net>
MIME-Version: 1.0
Message-Id: <0304040912450D.02225@pcj86.jena.mazet.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  4 00:12:15 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: MINI MOL <mini@nestec.net>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>, VISHNUDAS P <vishnudasp@nestec.net>

Am Donnerstag,  3. April 2003 14:52 schrieben Sie:
> Hi,
>
> We need a PCILynx based 1394 card as our work involves snooping all the
> packets in the 1394 bus as part of a 1394 bridge simulation.
>
> There is a comment in pcilynx.c in the 'generate_own_selfid' function  that
> "We assume a TSB21LV03A phy here."
>
> Does the current PCILynx have any restrictions regarding the PHY
> controller? Is this the only PCILynx PHY controller supported by the linux
> PCIlynx driver?

No (I think so). You should read comment further more: " ... This code 
doesn't support more than 3 ports on the PHY anyway." The TSB21LV03A or equ. 
TSB 41LV93A has only 3 ports. So this code will use only phyreg[3] to 
phyreg[5] for port identifications, because at phyreg[6] the code expect the 
contender value. This limits the code to PHYs with 3 ports only.

As far as I know the struct of PHY registers is vendor independent and 
specify in one of the IEEE1394 stuff.

>
> Also it would be helpful if anyone can suggest some PCILynx cards that
> works well with Linux.

Evaluation bord by Texas Instruments (originally) or "FireBoard 400" by 
Unibrain (http://www.unibrain.com).


Best regards.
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



