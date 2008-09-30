Date: Tue, 30 Sep 2008 17:48:42 +0200
Subject: Re: subject: bug-report: get no handle with libraw1394
Message-ID: <20080930154842.GA17701@till>
References: <20080930102145.GA16635@till> <48E241A4.5090205@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <48E241A4.5090205@s5r6.in-berlin.de>
From: Olaf Till <olaf.till@uni-jena.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tue, Sep 30, 2008 at 05:11:32PM +0200, Stefan Richter wrote:
> Olaf Till wrote:
> > -- Linux-kernel version: 2.6.18-6-amd64 (Debian stable)
> 
> Do you run 32bit libraw1394 (and 32bit client programs) on the 64bit
> kernel?

Probably yes. I never thoroughly informed myself about this topic, but
it's Debians distribution for i386, claiming to offer a 64bit-kernel
(probably the above) and other minimalistic support for 64-bit, like
tools to produce 64bit programs. But I never made provisions for
creating 64bit programs.

> If yes, you need kernel 2.6.23 or later due to 32bit
> compatibility bugs in the raw1394 driver in 64bit kernels.

Ok, thanks a lot. I'll try this, or maybe simply using the 486 kernel
image instead of amd64.

Olaf



