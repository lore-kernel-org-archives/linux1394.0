Message-Id: <200403192142.i2JLg4E9018464@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: usb and 1394 probs
In-Reply-To: <405A19D0.6000009@btinternet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 19 13:43:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jamaas@btinternet.com
Cc: linux1394-devel@lists.sourceforge.net

On 18 Mar, Jim Maas wrote:
> This may or may not be the appropriate place to ask this, but my USB 
> challenges appear associated with my 1394 challenges!

linux1394-user is the right place for 1394 setup problems. Though
I don't see direct 1394 probs in your error messages.

> Mounting local filesystem: mount fs type supermount not supported by kernel

You are running a distribution that uses supermount for removable
media. Supermount is not in the standard kernel. Download and
apply a patch from the supermount-ng project page at
sourceforge.net.
-- 
Stefan Richter
-=====-=-=-- --== =--==
http://arcgraph.de/sr/




