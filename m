From: Ben Collins <bcollins@debian.org>
Subject: Re: rev 617 broken for kernel 2.4.19 + libraw access
Message-ID: <20021020025746.GA506@phunnypharm.org>
References: <20021020015322.GA497@phunnypharm.org> <200210200217.g9K2HHEu004233@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200210200217.g9K2HHEu004233@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 19:58:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Oct 20, 2002 at 04:20:10AM +0200, Stefan Richter wrote:
> On 19 Oct, Ben Collins wrote:
> > I'm showing this aswell. What I can tell you is that sbp2 works fine for
> > me though. Please test with my r620 checkin (fixes the sem_getcount
> > problem), so you can see the tlable count per node please.
> 
> I already fetched 619, which indeed compiles fine on 2.4.19.
> The raw1394 problem remains. Here is a strace of testlibraw:

Ok, so this was my goofup from when I cleaned up the per-packet
completion task handling. Seems I ommited a call to
hpsb_set_packet_complete_task before sending off a read req.

Try r612.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



