Date: Sun, 9 Oct 2011 18:05:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Use posted writes for firewire-net.
Message-ID: <20111009180539.5ba42934@stein>
In-Reply-To: <1317066270-2310-1-git-send-email-stephan@gatzka.org>
References: <1317066270-2310-1-git-send-email-stephan@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan@gatzka.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 26 Stephan Gatzka wrote:
> Change memory region to ohci "middle address space". This effectively
> reduces the number of packets by 50%.

I finally managed to test it and pushed it to
git://git.user.in-berlin.de/s5r6/linux1394.git, master and for-next
branches.  I added to the changelog:

    [Stefan R.:]  This eliminates 1394 ack packets and improved throughput
    by a few percent in some tests with an S400a connection with and without
    gap count optimization.  Since firewire-net taxes the AR-req DMA unit of
    a FireWire controller much more than firewire-sbp2 (which uses the
    middle address space with PCI posted writes too), this commit also
    changes a related error printk into a ratelimited one as a precaution.
    
    Side note:  The IPv4-over-1394 drivers of Mac OS X 10.4, Windows XP SP3,
    and the Thesycon 1394 bus driver for Windows all use the middle address
    space too.

First I tested firewire-net performance before and after the patch withthe
following two nodes:

Phenom II X4 2.5 GHz, Agere FW643e, x86-64 kernel 3.0-rc6 + fixes
Core 2 Duo 2.33 GHz,  Agere FW323,  x86-32 kernel 3.1-rc8

I configured the 'performance' CPU frequency scaling governor.  Both
kernels have a few moderately (?) performance impacting debug options
enabled.  I tested with pure-ftpd on the Phenom and ncftp on the Core 2,
transferring a > 500 MB large file back and forth, but with the entire
file in the vfs caches.  I tested with gap count 5 and with gap count 63,
the latter simply by attaching a third node to the FW643e.

                        before patch    after patch
---------------------------------------------------------------
FW643e -> FW323 gc5     25   MB/s       circa 27 MB/s, unstable
FW643e <- FW323 gc5     20.5 MB/s       21   MB/s
FW643e -> FW323 gc63    20   MB/s       21   MB/s
FW643e <- FW323 gc63    18   MB/s       18.5 MB/s

Each number is an average out of four tests.  Variation within each group
of four tests was in the order of magnitude of 1.5 MB/s.

"Unstable" in "FW643e -> FW323 gc5, after" means that about each second
attempt to transfer the file got stuck, the route between the peers was
lost, and at least a 1394 bus reset had to be performed to get it back.

To determine whether the instability had anything to do with the patch or
was only coincidental, I removed it first on the FW323 without betterment,
then on the FW643e.  At that time I had a panic in firewire-net module
removal (which most definitely could not have been caused by the patch).  I
then decided to reboot into 3.1-rc8 instead of 3.0-rc6+ with the plan to
repeat the entire test series.

However, suddenly I get only about 15 MB/s throughput.  Pure-ftpd is
consuming 100% CPU on the Phenom CPU.  Perhaps I have kernel debug options
configured in which destroy CPU performance in these tests.  100 Mb/s
Ethernet with 10.5 MB/s FTP throughput results in about 30% CPU usage by
pure-ftpd though.  The ncftp client on the Core 2 uses about 70% CPU over
FireWire and over Ethernet alike.

I shall repeat that some other time with some saner kernels.  Or maybe
this box wants to be power-cycled or whatever.
-- 
Stefan Richter
-=====-==-== =-=- -=--=
http://arcgraph.de/sr/



