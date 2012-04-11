Date: Wed, 11 Apr 2012 21:44:45 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/6] firewire: core: wait for inaccessible devices after
	bus reset
Message-ID: <20120411214445.06652efa@stein>
In-Reply-To: <4F85A507.3000300@ladisch.de>
References: <4F85A4CB.5050204@ladisch.de>
	<4F85A507.3000300@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sf.net

On Apr 11 Clemens Ladisch wrote:
> @@ -1087,7 +1086,8 @@ static int reread_config_rom(struct fw_device *device, int generation)
>  			return REREAD_BIB_ERROR;
> 
>  		if (i == 0 && q == 0)
> -			return REREAD_BIB_GONE;
> +			/* inaccessible (see read_config_rom); retry later */
> +			return REREAD_BIB_ERROR;
> 
>  		if (q != device->config_rom[i])
>  			return REREAD_BIB_CHANGED;

It would be silly if a firmware first issued a bus reset and then just
starts to reconfigure its state.  This kind of bus reset is supposed to
announce to the peers that the Configuration ROM /has/ been changed.

But since silliness abounds in the real world, I agree to this change.
-- 
Stefan Richter
-=====-===-- -=-- -=-==
http://arcgraph.de/sr/

