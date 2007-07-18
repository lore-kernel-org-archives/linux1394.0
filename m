Message-ID: <469E2E65.80708@s5r6.in-berlin.de>
Date: Wed, 18 Jul 2007 17:14:45 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: optimize fw_core_add_address_handler
References: <tkrat.7fb20d4d0f814795@s5r6.in-berlin.de>
	<1184768536.26967.2.camel@hinata.boston.redhat.com>
In-Reply-To: <1184768536.26967.2.camel@hinata.boston.redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> we should probably add an 'alignment'
> field to the address handler struct though... or maybe pass it in as a
> parameter, since it's not used after the initial allocation.

Are there protocols which require alignment bigger than quadlet?
If yes, we also have to have a look at the userspace ABI.
-- 
Stefan Richter
-=====-=-=== -=== =--=-
http://arcgraph.de/sr/



