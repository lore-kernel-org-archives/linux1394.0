Message-ID: <463140D1.8060002@s5r6.in-berlin.de>
Date: Fri, 27 Apr 2007 02:16:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [-mm patch] unexport highlevel_host_reset
References: <20070425225716.8e9b28ca.akpm@linux-foundation.org>
	<20070426234732.GE3468@stusta.de>
In-Reply-To: <20070426234732.GE3468@stusta.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, ben.collins@ubuntu.com

Adrian Bunk wrote:
> highlevel_host_reset no longer has any modular users.

Thanks, I missed this when I removed the last usage outside the 1394
core.  Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-=== -=-- ==-==
http://arcgraph.de/sr/



