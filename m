Message-ID: <4B27ED31.9040500@s5r6.in-berlin.de>
Date: Tue, 15 Dec 2009 21:10:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] firewire: core: allow source filter for address
	handlers
References: <4B274305.905@ladisch.de> <4B27437F.4090700@ladisch.de>
	<4B27E6E6.103@s5r6.in-berlin.de>
In-Reply-To: <4B27E6E6.103@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>   - libraw1394
>     Can't use the filter.
> What's worse, libraw1394 will be broken by your RFC patch 4/4.  It
> generally cannot rely on having a local node's device file available for
> ioctls because of file permission/ ownership.

To finish the thought:  libraw1394 v2 clients don't/can't tell
libraw1394 from which device they intend to recieve FCP frames.
-- 
Stefan Richter
-=====-==--= ==-- -====
http://arcgraph.de/sr/



