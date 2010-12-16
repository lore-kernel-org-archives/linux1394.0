Subject: Re: [PATCH net-2.6] llc: fix a device refcount imbalance
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <1291866395.7792.31.camel@maxim-laptop>
References: <1291537161.2806.109.camel@edumazet-laptop>
	<1291548233.2806.212.camel@edumazet-laptop>
	<1291550606.2806.237.camel@edumazet-laptop>
	<20101208.095920.229730656.davem@davemloft.net>
	<1291866395.7792.31.camel@maxim-laptop>
Date: Thu, 16 Dec 2010 23:49:11 +0200
Message-ID: <1292536151.19587.6.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Miller <davem@davemloft.net>
Cc: eric.dumazet@gmail.com, netdev@vger.kernel.org, jmorris@namei.org, stable@kernel.org, opurdila@ixiacom.com, stefanr@s5r6.in-berlin.de, kuznet@ms2.inr.ac.ru, linux1394-devel@lists.sourceforge.net, kaber@trash.net

On Thu, 2010-12-09 at 05:46 +0200, Maxim Levitsky wrote:
> On Wed, 2010-12-08 at 09:59 -0800, David Miller wrote:
> > From: Eric Dumazet <eric.dumazet@gmail.com>
> > Date: Sun, 05 Dec 2010 13:03:26 +0100
> > 
> > > [PATCH net-2.6] llc: fix a device refcount imbalance
> > > 
> > > commit abf9d537fea225 (llc: add support for SO_BINDTODEVICE) added one
> > > refcount imbalance in llc_ui_bind(), because dev_getbyhwaddr() doesnt
> > > take a reference on device, while dev_get_by_index() does.
> > > 
> > > Fix this using RCU locking. And since an RCU conversion will be done for
> > > 2.6.38 for dev_getbyhwaddr(), put the rcu_read_lock/unlock exactly at
> > > their final place.
> > > 
> > > Signed-off-by: Eric Dumazet <eric.dumazet@gmail.com>
> > 
> > Applied and queued up for -stable.
> 
> Hi,
> 
> Could I kindly ask if my patch is accepted?
> 
> Best regards,
> 	Maxim Levitsky
> 

Anybody?

Best regards,
	Maxim Levitsky




