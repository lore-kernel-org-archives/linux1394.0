Subject: Re: the difference between the two isochronous transmission paths
	in ohci1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200502071409.j17E9SR12925@netlx014.civ.utwente.nl>
References: <200502071409.j17E9SR12925@netlx014.civ.utwente.nl>
Message-Id: <1107793445.17486.10.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  7 08:33:12 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2005-02-07 at 15:21 +0100, Zhang Yuchen wrote:
> Hi,
> the ohci1394 driver shows two different paths for isochronous transmission:
> e.g. the one thru "ohci_xmit", "dma_trm_flush" ,"insert_packet", and another
> one thru raw1394 iso transmission. What is the difference between these two?

One works, the other does not. We will start cleaning this up soon.

> Which one is more effective for isochronous transmission?

The one shown in raw1394 and identified as "rawiso"





