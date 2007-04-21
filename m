Message-ID: <462A0BBA.4030200@s5r6.in-berlin.de>
Date: Sat, 21 Apr 2007 15:03:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] eth1394: fix error path in module_init
References: <20070421093626.GA11391@APFDCB5C>
In-Reply-To: <20070421093626.GA11391@APFDCB5C>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Akinobu Mita <akinobu.mita@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Akinobu Mita wrote:
> This patch fixes some error handlings in eth1394:
> 
> - check return value of kmem_cache_create()
> - cleanup resources if hpsb_register_protocol() fails

Committed to linux1394-2.6.git. Thanks,
-- 
Stefan Richter
-=====-=-=== -=-- =-=-=
http://arcgraph.de/sr/



