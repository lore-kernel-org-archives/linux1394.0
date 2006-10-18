Message-ID: <4536A52C.8090206@s5r6.in-berlin.de>
Date: Thu, 19 Oct 2006 00:05:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] video1394: small optimizations to frame retrieval codepath
References: <20061018203714.348B57B40A0@zog.reactivated.net>
In-Reply-To: <20061018203714.348B57B40A0@zog.reactivated.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Drake <ddrake@brontes3d.com>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Daniel Drake wrote:
> Add some GCC branch prediction optimizations to unlikely error/safety
> conditions in the ioctl handling code commonly called during an application's
> capture loop.

Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-==- =-=- =--==
http://arcgraph.de/sr/



