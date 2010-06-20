Message-ID: <4C1E86B8.9080909@s5r6.in-berlin.de>
Date: Sun, 20 Jun 2010 23:23:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 bug: implementation not forward compatible
References: <4C1E1FD2.7040409@s5r6.in-berlin.de>
	<AANLkTilmDaLZd3kRyk4M4pqDFreRXmWxEj_cOS3UCtbt@mail.gmail.com>
In-Reply-To: <AANLkTilmDaLZd3kRyk4M4pqDFreRXmWxEj_cOS3UCtbt@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <david.moore@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> Yes, I agree that it seems sensible to stop updating FW_CDEV_VERSION.  It
> doesn't really serve a useful purpose for client code.  The returned value
> in get_info.version is what clients should use for run-time feature checks.
> 
> As an aside, libdc1394 also fills in get_info.version with FW_CDEV_VERSION,
> but since libdc1394 uses a local copy of the firewire-cdev header, it has
> been safe.  However, it's probably a good idea for libdc1394 to stop using
> FW_CDEV_VERSION too so nobody gets any bad ideas.

FW_CDEV_VERSION from a local copy of the kernel headers is actually
fully correct as value for the client-side ABI version.  So, if a
programmer uses libdc1394 sources as an example for an own
implementation, he is right if he not only copies the get_info.version =
FW_CDEV_VERSION part but also uses a local copy of the header like in
libdc1394's source tree.  Unless he wanted to use features from ABI v4
or later... %-)
-- 
Stefan Richter
-=====-==-=- -==- =-=--
http://arcgraph.de/sr/



