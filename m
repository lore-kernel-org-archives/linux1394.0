Message-ID: <4518ECE4.4000707@s5r6.in-berlin.de>
Date: Tue, 26 Sep 2006 11:03:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: raw1394 security sandbox patch
References: <200609241701.23365.dan@dennedy.org>
	<4518E697.5050503@s5r6.in-berlin.de>
	<4518EBEA.5060106@s5r6.in-berlin.de>
In-Reply-To: <4518EBEA.5060106@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> What if we deny async read/write/lock access by default

IRM registers and maybe the config ROM excepted

> but enable it (for address ranges or totally) if a device was bound
> to the raw1394 driver?
-- 
Stefan Richter
-=====-=-==- =--= ==-=-
http://arcgraph.de/sr/



