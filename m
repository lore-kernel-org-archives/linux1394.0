Message-Id: <200210221948.g9MJmdSE029379@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Linux1394-cvslog] rev 640 - trunk
In-Reply-To: <E183zQR-0004yq-00@zachery.phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 12:49:17 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 22 Oct, SVN User wrote:
> Author: bencollins
> Date: 2002-10-22 09:50:27 -0400 (Tue, 22 Oct 2002)
> New Revision: 640
> 
> Modified:
>    trunk/nodemgr.c
> Log:
> Call kmalloc with ATOMIC in addhost. Everywhere in knodemgrd can use
> GFP_KERNEL though.

Would this be valid for sbp2.c / sbp2_add_host(), too?
-- 
Stefan Richter
-=====-=--=- =-=- =-==-
http://arcgraph.de/sr/




