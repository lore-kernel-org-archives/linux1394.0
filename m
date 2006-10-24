Message-ID: <453DB9DA.3040702@s5r6.in-berlin.de>
Date: Tue, 24 Oct 2006 08:59:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: fix printk format warning
References: <20061023214436.880d382e.randy.dunlap@oracle.com>
In-Reply-To: <20061023214436.880d382e.randy.dunlap@oracle.com>
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Randy Dunlap <randy.dunlap@oracle.com>
Cc: akpm <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

Randy Dunlap wrote:
> Fix printk format warning:
> drivers/ieee1394/nodemgr.c:364: warning: long long unsigned int format, u64 arg (arg 3)
...
Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-==- =-=- ==---
http://arcgraph.de/sr/



