From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030311204329.A6935@morpheus>
References: <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net> <20030304141059.A6407@morpheus> <1046816608.8609.157.camel@insanity.tek.net> <20030305001830.A7323@morpheus> <1047399839.10181.204.camel@insanity.tek.net> <20030311180923.C6441@morpheus> <1047432326.10180.424.camel@insanity.tek.net>
Mime-Version: 1.0
In-Reply-To: <1047432326.10180.424.camel@insanity.tek.net>; from rah@bash.sh on Wed, Mar 12, 2003 at 01:25:27AM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 17:44:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Mark Knecht <markknecht@attbi.com>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Bob Ham (rah@bash.sh) wrote:
> Synchronous jack driver:
> Asynchronous jack driver:
> Asynchronous jack client:
> ...
> I *think* that should be right; tell me if I'm not :)

Looks good to me!

Though I'd hope that you can get away without using another thread for
the asynchronous case. You should be able to have a single thread that
waits on both raw1394's file descriptor and Jack's file descriptor(s)
in poll(). I don't think true concurrency is essential for this.

(you *could* use an approach like you did before - not completing the
raw1394 loop_iterate() until after Jack is ready to transmit or
receive its samples - just don't wait so long that the DMA buffer goes
completely empty)

Regards,
Dan



