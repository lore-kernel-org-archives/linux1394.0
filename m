Message-ID: <41CB6383.6010300@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [SVN-Commits] rev 1239 - trunk
References: <E1CcD7N-0006au-Md@bristol.swissdisk.com>
In-Reply-To: <E1CcD7N-0006au-Md@bristol.swissdisk.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 23 16:32:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Modified:
>    trunk/raw1394.c
> Log:
> Cleanup with Lindent.
> Adds basic sysfs support for udev etc.

I have linux-2.6.10-rc3 on Mandrake 9.2 here, without udev. Since rev 
1239, raw1394 cannot be loaded anymore. "modprobe raw1394" just exits 
silently. Is this behaviour expected?
-- 
Stefan Richter
-=====-=-=-- ==-- ==---
http://arcgraph.de/sr/



