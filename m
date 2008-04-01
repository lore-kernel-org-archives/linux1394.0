Message-ID: <47F2A844.4020303@s5r6.in-berlin.de>
Date: Tue, 01 Apr 2008 23:25:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [2.6 patch] drivers/firewire/: cleanups
References: <20080330232210.GN28445@cs181133002.pp.htv.fi>	
	<47F299F1.7000908@s5r6.in-berlin.de>
	<1207084184.6913.5.camel@gaara.boston.redhat.com>
In-Reply-To: <1207084184.6913.5.camel@gaara.boston.redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: Adrian Bunk <bunk@kernel.org>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> All these symbols were exported deliberately, as part of the in-kernel
> firewire api.  Of course, the only in-kernel user of this API is the
> fw-sbp2 driver, which doesn't use these symbols.  For example, an IP
> over firewire driver will need the add/remove descriptor functions.  But
> I guess we can un-un-export those symbols if/when we write suchs a
> driver.

I anticipated that you would agree. ;-)  Thanks for the reply,
-- 
Stefan Richter
-=====-==--- -=-- ----=
http://arcgraph.de/sr/



