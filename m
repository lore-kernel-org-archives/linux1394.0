From: Gerald Britton <gbritton@doomcom.org>
Subject: Re: sbp2 hanging
Message-ID: <20021211134801.A22766@nevermore.toe.doomcom.org>
References: <20021211181746.GA1119@shookay.newview.com>
Mime-Version: 1.0
In-Reply-To: <20021211181746.GA1119@shookay.newview.com>; from mathieu@newview.com on Wed, Dec 11, 2002 at 01:17:46PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 10:49:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <mathieu@newview.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Dec 11, 2002 at 01:17:46PM -0500, Mathieu Chouquet-Stringer wrote:
> as Ben told me, I just retrieved the latest version of the trunk using
> wget. Recompiled it (under 2.4.20) and installed it. Well, it doesn't work
> that well: instead of getting oops, null pointers or invalid instructions
> (that's what I get with my ipod with vanilla 2.4.20), sbp2 hangs (lsmod
> reports (initializing) forever and if I unplug/replug the think the machine
> freezes.

I reported the same problem on 21 November but didn't get any replies.  The
sbp2 driver appears to hang in down() when it's waiting on packet state
changes.

				-- Gerald




