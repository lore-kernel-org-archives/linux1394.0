Message-ID: <49454C08.4040600@s5r6.in-berlin.de>
Date: Sun, 14 Dec 2008 19:10:16 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Patch] fix two resource allocation bugs in fw-cdev.c
References: <20080926203545.GD3935@redhat.com>
In-Reply-To: <20080926203545.GD3935@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote on 2008-09-26:
> Bug #2: the release_client_resource() function does not check the type
> of the resource it is being asked to free.  Because the handle numbers
> can come directly from userspace, a malicious or buggy program may
> free resources that it shouldn't, possibly causing a program crash.

OK, I didn't find this check useful.  But
  - as soon as we use idr to manage handles which reuses freed IDs and
  - as soon as we add iso bandwidth/channel resources which can vanish
    underneath the client at any time,
the client is indeed in danger to call an allocation ioctl for a handle
which has been freed and already reused for another resource.
-- 
Stefan Richter
-=====-==--- ==-- -===-
http://arcgraph.de/sr/



