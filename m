Date: Wed, 26 Jun 2013 23:59:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 60171] New: firewire camera - DMA ring buffer being
	read/played twice in YUV422 mode
Message-ID: <20130626235943.18c9eca3@stein>
In-Reply-To: <bug-60171-52301@https.bugzilla.kernel.org/>
References: <bug-60171-52301@https.bugzilla.kernel.org/>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

On Jun 26 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=60171

I can't reproduce this here with Unibrain Fire-i or Apple iSight on VIA
VT6306 or TI TSB43AB22A, kernel 3.9 with firewire drivers patched to what
is released in kernel 3.10.  Using Coriander from an older CVS checkout
(shows itself as version 2.0.0-rc5) and libdc1394 from a git checkout from
February.  Furthermore, I don't remember a similar report from
libdc1394-devel which is where many IIDC-on-Linux developers and users are
subscribed.

Would you be able to invest the necessary time to find the exact pair of
3.n and 3.n+1 kernel versions (alias 3.n.0 and 3.n+1.0) between which the
regression was introduced?  Compiling the intermediate kernel versions may
take some time, but if you do this as a bisection search you will need
to test only a few kernels.  (No need to test 3.n.m kernels with m > 0, nor
3.n-rc kernels.)
-- 
Stefan Richter
-=====-===-= -==- ==-=-
http://arcgraph.de/sr/



