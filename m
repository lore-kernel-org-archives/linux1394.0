Message-ID: <4D0BDA40.3000808@s5r6.in-berlin.de>
Date: Fri, 17 Dec 2010 22:46:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] firewire: net: set carrier state at ifup
References: <1290996593-32416-1-git-send-email-maximlevitsky@gmail.com>	<1291779177.32420.8.camel@maxim-laptop>	<20101208040559.20639.qmail@stuge.se>	<1291809485.5421.0.camel@maxim-laptop>	<20101212180916.71a57a71@stein>	<1292195134.3136.296.camel@localhost>	<20101213014602.6bc2727b@stein>	<20101214000154.06ec5153@stein>	<1292370374.28932.9.camel@maxim-laptop>	<20101216232327.43c7228c@stein>
	<20101217222233.708e950e@stein>
In-Reply-To: <20101217222233.708e950e@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> we can alas not use fwnet_device_mutex to serialize access to
> dev->peer_count (as I originally wanted).  This would cause a lock
> inversion:
>   - fwnet_probe | takes fwnet_device_mutex
>       + register_netdev | takes rtnl_mutex
>   - devinet_ioctl | takes rtnl_mutex
>       + fwnet_open | ...must not take fwnet_device_mutex

which harmless because devinet_ioctl will never happen before register_netdev.
But lockdep doesn't know this and makes noise.
-- 
Stefan Richter
-=====-==-=- ==-- =---=
http://arcgraph.de/sr/



