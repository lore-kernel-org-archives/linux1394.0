Date: Sun, 14 Jun 2009 11:35:41 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Current IPv4 over 1394 patches
In-Reply-To: <tkrat.9bb1809b35e20197@s5r6.in-berlin.de>
Message-ID: <tkrat.f636497689539e14@s5r6.in-berlin.de>
References: <tkrat.9bb1809b35e20197@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> this is what I got at the moment.  I allowed myself to push this out to
> a new "net" branch at linux1394-2.6.git:
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git net
>     http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=shortlog;h=net

In a test of these with an OS X 10.4 x86 peer, an ssh file transfer from
there to Linux broke up early with sshd on Linux reporting 'invalid MAC
on input' or something and scp on the Mac reporting 'Connection reset by
peer' after 178 MB transferred and 'Lost connection' after 183 MB
transferred.  After that, ifdown worked but unloading the drivers
resulted in an oops in firewire-ohci in ar_context_release.

In a test before that, I ran drivers with patches which I wrote
yesterday; I'm going to post them in a minute.  In this test, I
successfully copied a ~500 MB file from Mac/sshd to Linux/scp.  Then I
tried to copy the file again from Mac/scp to Linux/sshd, and Linux
locked up at a transfer progress of 6080 kB (panic in atomic context; no
panic message collected).

Possible causes:
  - bugs in firewire-ohci's AR Req DMA
    Before firewire-net we never used AR Req DMA to receive large block
    requests in fast succession.  (It was only used for SBP-2 status
    writes which are small, and FCP responses which usually are small
    but even i they get as big as 512 bytes they aren't sent in fast
    succession.)
  - bugs in firewire-net
    Mine, or Jay's.
-- 
Stefan Richter
-=====-==--= -==- -===-
http://arcgraph.de/sr/




