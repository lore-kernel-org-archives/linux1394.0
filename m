Message-ID: <43DD142E.8040005@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ohci1394: log physical posted write errors
References: <tkrat.ee29dc9f3f3d66e9@s5r6.in-berlin.de>
In-Reply-To: <tkrat.ee29dc9f3f3d66e9@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 29 11:18:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net, Peter Larsen <plarsen@famlarsen.homelinux.com>

I wrote:
> +	if (event & OHCI1394_postedWriteErr) {
> +		PRINT(KERN_ERR, "physical posted write error");
> +		/* no recovery strategy yet, had to involve protocol drivers */
> +	}

One of my 1394b disks tends to deliver corrupted data. No error messages 
came from the drivers. I wondered whether the 1394b card on the 32bit 
PCI bus of my VIA KM266 based PC might have difficulties with physical 
posted writes, therefore the patch. I tested the disk several hours, and 
although I got occasionally corrupt data again, no posted write error 
was logged.

This patch should be integrated nevertheless since it helps eliminate 
(or perhaps identify) a possible source of problems.
-- 
Stefan Richter
-=====-=-==- ---= ===-=
http://arcgraph.de/sr/



