Message-ID: <4873F3F4.7060002@s5r6.in-berlin.de>
Date: Wed, 09 Jul 2008 01:10:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] fw_send_request_sync()
References: <20080708184212.GA30321@redhat.com>
In-Reply-To: <20080708184212.GA30321@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> In the third version of my ISO resource management patch, I wrote
> fw_send_request_sync(), then ended up not using it.

Hmm...  Reallocation is going to be performed in the workqueue thread 
context.  Maybe it can make good use of a fw_send_request_sync().  And 
perhaps allocation and deallocation could be encapsulated in a workqueue 
job too.  Or actually be implemented as blocking operations in fw-iso.c 
which are called from a workqueue job of fw-cdev.c.

(Anyways; as soon as someone writes an IP over 1394 driver, there will 
be a second user of iso resource allocation.  And a port of this new DVB 
driver from ieee1394 to firewire would presumably be another user.  We 
can refactor the fw-cdev independent parts of iso resource (re-, 
de-)allocation when those other one or two users of it actually appear 
and we know what they need.)
-- 
Stefan Richter
-=====-==--- -=== -=--=
http://arcgraph.de/sr/



