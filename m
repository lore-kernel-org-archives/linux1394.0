Message-ID: <4612BF8A.4080903@s5r6.in-berlin.de>
Date: Tue, 03 Apr 2007 22:56:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2.6.21-rc5-mm4] ieee1394_core printk format
References: <20070403130047.5d6f9170.randy.dunlap@oracle.com>
In-Reply-To: <20070403130047.5d6f9170.randy.dunlap@oracle.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Randy Dunlap <randy.dunlap@oracle.com>
Cc: akpm <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

Randy Dunlap wrote:
> Fix printk format string:
> drivers/ieee1394/ieee1394_core.c:702: warning: format '%d' expects type 'int', but argument 2 has type 'size_t'

Committed to linux1394-2.6.git. Thanks,
-- 
Stefan Richter
-=====-=-=== -=-- ---==
http://arcgraph.de/sr/



