Subject: Re: allocation failed: out of vmalloc space error treating and  
	VIDEO1394 IOC LISTEN CHANNEL ioctl failed problem
From: Arjan van de Ven <arjan@infradead.org>
In-Reply-To: <45ABC1A2.90109@tmr.com>
References: <mailman.59.1168027378.1221.libdc1394-devel@lists.sourceforge.net>
	<200701100023.39964.theSeinfeld@users.sourceforge.net>
	<tkrat.c0a43c7c901c438c@s5r6.in-berlin.de>
	<1168802934.3123.1062.camel@laptopd505.fenrus.org>
	<45ABC1A2.90109@tmr.com>
Date: Mon, 15 Jan 2007 10:20:22 -0800
Message-Id: <1168885223.3122.304.camel@laptopd505.fenrus.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Davidsen <davidsen@tmr.com>
Cc: theSeinfeld@users.sourceforge.net, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, libdc1394-devel@lists.sourceforge.net


> > 
> I've used vmalloc in the past, and not had a problem, but it is a fair 
> question, how do you find out how much space is available? Other than a 
> binary vmalloc/release loop.

that's a really hard question since it's dynamic;
I suppose a good rule of thumb is "never expect more than 16Mb to work"
(when I said "64Mb" that was for the kernel as a whole, and there's
other users than just "you" :)

if you need that much you probably should redesign your algorithms to
not need vmalloc in the first place....


-- 
if you want to mail me at work (you don't), use arjan (at) linux.intel.com
Test the interaction between Linux and your BIOS via http://www.linuxfirmwarekit.org




