From: Andi Kleen <ak@suse.de>
Subject: Re: Unnecessary BKL contention in video1394
Date: Thu, 19 Oct 2006 15:27:42 +0200
References: <1161203487.28713.8.camel@systems03.lan.brontes3d.com>
	<45369E69.30007@s5r6.in-berlin.de>
	<1161263978.2845.6.camel@systems03.lan.brontes3d.com>
In-Reply-To: <1161263978.2845.6.camel@systems03.lan.brontes3d.com>
MIME-Version: 1.0
Message-Id: <200610191527.42802.ak@suse.de>
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Drake <ddrake@brontes3d.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org


> Adding Andi Kleen to CC, who added the BKL around __video1394_ioctl a
> long while back (when converting video1394 to compat_ioctl).
> 
> I don't feel that any replacement protection is needed, since the
> critical sections (where structures are used both in interrupts and in
> file_operations) are already protected by spinlocks.

Fine by me. I just did it to preserve old semantics because I didn't want
to audit the 1394 locking.  But if you think it's not needed feel free to remove
them.

-andi



