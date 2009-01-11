Date: Sun, 11 Jan 2009 23:07:25 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394 2/3] Use new iso resource allocation ioctls
In-Reply-To: <tkrat.f2f051047cc81ce7@s5r6.in-berlin.de>
Message-ID: <tkrat.c40cbe534271e047@s5r6.in-berlin.de>
References: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
	<tkrat.f2f051047cc81ce7@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On 11 Jan, Stefan Richter wrote:
> This allows raw1394_bandwidth_modify() and raw1394_channel_modify()
> to work on juju without write access to the IRM's character device file.

A loosely related side note:

It seems to me that libraw1394's raw1394_bandwidth_modify() and
raw1394_channel_modify() API is prone to races with bus resets if used
for reallocation.  To be really accurate, the libraw1394 API (and then
also the new ioctl kernel API) would have to be changed to take a
generation argument.  This would allow the client to ensure that it
reallocates bandwidth only once per generation.

But a better alternative to such an API change would be to switch to the
kernel API variant with automatic reallocation.
-- 
Stefan Richter
-=====-==--= ---= -=-==
http://arcgraph.de/sr/




