From: Ben Collins <bcollins@debian.org>
Subject: Re: [Linux1394-cvslog] rev 623 - trunk
Message-ID: <20021020172822.GJ696@phunnypharm.org>
References: <E1839rI-0003q9-00@zachery.phunnypharm.org> <m3lm4ti0bm.fsf@DK300KRH.bang-olufsen.dk> <20021020160401.GF696@phunnypharm.org> <m3fzv1hyns.fsf@DK300KRH.bang-olufsen.dk> <20021020170611.GG696@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021020170611.GG696@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 10:29:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

> 
> 	void *(myhandler) (hpsb_request_t request, void *);
> 

I forgot to mention two things about this new scheme I am proposing,
with relation to this callback.

Right now, our callback is only executed if the packet succeeds.
Generally cleanup for a transmission is done regardless of success (see
raw1394 and sbp2, as they call the callback manually when a packet
fails).

So, IMO, the callback should be unconditional in this new scheme. The
callback would check for success or failure and take action accordingly.
Again, no special casing like we have now. Doing this everywhere:

	packet = hpsb_make_writepacket(...);

	if (!packet) return -ENOMEM;

	hpsb_add_packet_completiong_task(packet, myfunc, data);
	if (!hpsb_send_packet(packet)) {
		myfunc(data);
		return -EIO;
	}

Is sort of pointless when we can do:

	hpsb_write(..., QUEUE_ALWAYS, myfunc, data);


Also, all lowlevel resources are cleaned up (IOW, not guaranteed to
remain available) after the callback returns. The exception to this
would be if you did a block read request and passed your own buffer for
for the packet to use.


Ben

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



