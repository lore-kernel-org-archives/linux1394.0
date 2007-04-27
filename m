Message-ID: <4632543C.4000207@s5r6.in-berlin.de>
Date: Fri, 27 Apr 2007 21:51:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] ieee1394: ohci1394: add reg_flush, remove bogus
	barriers
References: <tkrat.d79e708fd3f5b582@s5r6.in-berlin.de>
	<tkrat.c70ebf03a060487a@s5r6.in-berlin.de>
	<tkrat.02a53f16eeaf51ef@s5r6.in-berlin.de>
In-Reply-To: <tkrat.02a53f16eeaf51ef@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Date: Mon, 5 Mar 2007 03:44:52 +0100 (CET)
...
> Add a utility function to flush MMIO writes.
> Remove some mb()s which didn't do anything.

BTW, I think I won't push this and a few other of the pending ohci1394
changes to Linus this time; maybe I even drop them entirely from
linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-=== -=-- ==-==
http://arcgraph.de/sr/



