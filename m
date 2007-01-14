Date: Sun, 14 Jan 2007 20:19:18 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: allocation failed: out of vmalloc space error treating and
	=?iso-8859-1?Q?VIDEO1394_IOC_LISTEN_CHANNEL_ioctl=A0failed_problem?=
In-Reply-To: <200701100023.39964.theSeinfeld@users.sourceforge.net>
Message-ID: <tkrat.c0a43c7c901c438c@s5r6.in-berlin.de>
References: <mailman.59.1168027378.1221.libdc1394-devel@lists.sourceforge.net>
	<200701100023.39964.theSeinfeld@users.sourceforge.net>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: theSeinfeld@users.sourceforge.net, linux-kernel@vger.kernel.org
Cc: libdc1394-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

On 10 Jan, Peter Antoniac wrote:
[...]
> Problem is: how to get the VMALLOC_RESERVED value for the kernel that is 
> running? I couldn't find any standard way to do that (something to apply to 
> GNU Linux and the like). All the things I could get were the default value 
> being 128MiB :) and that is it. Now, I could just put 128, but what if 
> somebody changes that, or in some new distro suddenly decides to make it 
> different? Even worse, what if it is an old kernel with 64 setting?
[...]

Maybe somebody at LKML has answers?
-- 
Stefan Richter
-=====-=-=== ---= -===-
http://arcgraph.de/sr/




