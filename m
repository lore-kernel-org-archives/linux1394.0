Subject: Re: eth1394 (hpsb_iso_recv_init in interrupt)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030328223135.A925@morpheus>
References: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com>
	<20030328130027.GI12608@phunnypharm.org>
	<1048894503.1899.1231.camel@stevek>  <20030328223135.A925@morpheus>
Message-Id: <1049128616.589.1349.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 31 11:15:00 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-03-28 at 19:31, Dan Maas wrote:
> Hi guys - while we are discussing eth1394 - I noticed one little item
> working on rawiso - eth1394 has a call to hpsb_iso_recv_init() inside
> of ether1394_tx(), which AFAIK might occur in interrupt
> context. hpsb_iso_*_init() shouldn't be called from an interrupt
> because they need to do a lot of non-trivial memory and page table
> management. I'll leave it up to you how to handle this.

Rampi's fixes to my link fragmentation patch should already take care of
this.  The iso context is not initialized when the eth1394 device is
opened.

> 
> If you need the ability to change ISO channels without shutting down
> and reinitializing the context, I can add that for you.

I don't think there's really any need for special need for this
functionality for eth1394.  One code even question the code even
handling the capability of changing broadcast channels due to a bus
reset as the current spec explicitly states that channel 31 is the
broadcast channel.  I originally coded it that way thinking that a a
future version of the 1394 spec may make the channel number field of the
BROADCAST_CHANNEL register modifiable.

> 
> Regards,
> Dan
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




