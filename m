Message-Id: <1270386962.25488.1368218825@webmail.messagingengine.com>
From: "Clemens Ladisch" <clemens@ladisch.de>
MIME-Version: 1.0
References: <4BB4B0BF.7070806@ladisch.de> <4BB5D3A4.7060409@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/4] firewire: ohci: enable 1394a enhancements
In-Reply-To: <4BB5D3A4.7060409@s5r6.in-berlin.de>
Date: Sun, 04 Apr 2010 15:16:02 +0200
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > +static int ohci_configure_1394a_enhancements(struct fw_ohci *ohci)
> 
> Perhaps better named configure_1394a_phy_enhancements().

The link is configured too (the aPhyEnhanceEnable bit tells the link
that it can use 1394a request when talking with the PHY).


Okay, changed patches follow (1 and 3).


Regards,
Clemens



