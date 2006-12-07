Message-ID: <45786F07.80400@s5r6.in-berlin.de>
Date: Thu, 07 Dec 2006 20:44:07 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iSight audio driver + csr1212.c patch
References: <mailman.0.1165452724.10472.linux1394-devel@lists.sourceforge.net>
	<8C871747-EAF5-4619-99C5-DFCD5C84257B@dyne.org>
In-Reply-To: <8C871747-EAF5-4619-99C5-DFCD5C84257B@dyne.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: xant <xant@dyne.org>
Cc: linux1394-devel@lists.sourceforge.net

xant wrote:
> During the last weeks I have worked on a linux driver to support the
> audio unit included in the apple iSight firewire camera.
> I've released code and some info regarding how to compile and use it at
> the url: http://lisight.sourceforge.net .
> 
> I made it in kernel space, instead of using the raw1394 userspace
> interface, because I needed an ALSA device to be created to let me access
> the isight microphone from different applications.
[...]

I just scrolled through your code. What are your and other people's
opinion on submitting this driver for mainline Linux? It's less than 900
lines of code, the TODO file is 4 lines. :-)

Needless to say, out-of-tree drivers are problematic to maintain and
install.
-- 
Stefan Richter
-=====-=-==- ==-- --===
http://arcgraph.de/sr/



