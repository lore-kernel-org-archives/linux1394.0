Date: Wed, 14 Mar 2007 18:49:22 -0800
From: Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [Bugme-new] [Bug 8198] New: udevd triggers oops when walking
	through /sys
Message-Id: <20070314184922.b9252598.akpm@linux-foundation.org>
In-Reply-To: <200703150049.l2F0nwDN021600@fire-2.osdl.org>
References: <200703150049.l2F0nwDN021600@fire-2.osdl.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugme-daemon@bugzilla.kernel.org

> On Wed, 14 Mar 2007 17:49:58 -0700 bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=8198

Looking at the full dmesg I'm thinking that eth1394 might be the
culprit here.



