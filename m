Date: Wed, 19 May 2010 12:05:43 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH] two bugs, one patch
Message-ID: <20100519160542.GA10020@redhat.com>
References: <20100518145732.GA18788@redhat.com> <4BF38510.6020005@ladisch.de>
Mime-Version: 1.0
In-Reply-To: <4BF38510.6020005@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, May 19, 2010 at 08:28:32AM +0200, Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > 2: The incoming size of a LOCK_COMPARE_SWAP is 8 bytes, but the reply
> > length is four bytes.  There was no way for -cdev to tell -transaction
> > that the length on reply is different from the request length.
> 
> And it should not be necessary to tell it, because the reply length is
> fixed by the specification; -transaction should just compute the length
> itself.

> > This has been lightly tested by me using my fwhack swiss-army-knife.
> 
> This patch is untested.  BTW, is that f-whack available anywhere?

(I think of it as fw-hack, which is a change from its original name of
irmtool.  I wrote it to test my ISO resource management patches, way
back when. . .)

Not currently.  It has a target audience of about four people, and
you, me, and s5r6 are three of them.  Also, it tends to get modified
to better test whatever I'm finding bugs in at the moment.

Would you like a copy?  It's about 2k source lines of barely commented
goodness, and the online help tends to lag behind the code a bit, but
it's a great tool for poking around on a firewire bus.

> --8<---------------------------------------------------------------->8--
> firewire: check cdev response length
> 
> Add a check that the data length in the SEND_RESPONSE ioctl is correct.
> Incidentally, this also fixes the previously wrong response length of
> software-handled lock requests.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>


I like this version of the patch.  Not trusting userspace is obviously
the right thing to do.

Should we add length checking on the send_request() side as well?

			-- JF



