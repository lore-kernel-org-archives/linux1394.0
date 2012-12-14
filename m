Date: Fri, 14 Dec 2012 20:18:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
Message-ID: <20121214201809.20f1aba5@stein>
In-Reply-To: <e89e21ae537c4999a5d668045aaf994b@kabelmail.de>
References: <e89e21ae537c4999a5d668045aaf994b@kabelmail.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ralf Moder <muadib1968@kabelmail.de>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 14 Ralf Moder wrote:
> Actual kernel version: 3.4.10 
[...]
> wait_for_completion [...] never returns in case of failure. A bus reset
> at a bad moment was my first suspicion but a firespy trace from all lock
> requests looks good. For every lock request there is also a lock response. 

But are there also AT-req and AR-resp interrupts issued by the local link
layer controller?  IIRC the drivers rely on receiving those.  OTOH certain
buggy LLCs (the JMicron ones) occasionally drop into the state in which
they don't send DMA related interrupts anymore, and thereby block our
kernel threads indefinitely.
-- 
Stefan Richter
-=====-===-- ==-- -===-
http://arcgraph.de/sr/



