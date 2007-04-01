Message-ID: <46104726.2030603@s5r6.in-berlin.de>
Date: Mon, 02 Apr 2007 01:58:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] eth1394: Move common recv_init code to helper function
References: <20070401100633.306ad506.khali@linux-fr.org>
In-Reply-To: <20070401100633.306ad506.khali@linux-fr.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jean Delvare <khali@linux-fr.org>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

Jean Delvare wrote:
> There is some common code between ether1394_open and ether1394_add_host
> which can be moved to a separate helper function for a slightly smaller
> eth1394 driver (-160 bytes on i386.)

Committed to linux1394-2.6.git. Thanks.
-- 
Stefan Richter
-=====-=-=== -=-- ---=-
http://arcgraph.de/sr/



