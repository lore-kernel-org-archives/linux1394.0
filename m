Message-ID: <46a038f9050530021340c3f13e@mail.gmail.com>
From: Martin Langhoff <martin.langhoff@gmail.com>
Reply-To: Martin Langhoff <martin.langhoff@gmail.com>
Subject: Re: PL3507 and testing Al Viro's patch
In-Reply-To: <4299E931.8030406@s5r6.in-berlin.de>
Mime-Version: 1.0
References: <46a038f9050528042830d7d535@mail.gmail.com>
	 <46a038f90505290629249a53d2@mail.gmail.com>
	 <4299E931.8030406@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 30 02:15:14 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan,

I owe you a beer. With the latest firmware the drive is detected and
works correctly!

 - it works with the stock Ubuntu 2.6.11-1-powerpc kernel, as well as
a hand-compiled 2.6.11.9
 - it does NOT work with 2.6.11 + latest ieee + Al Viro's patches. It
doesn't error out, but the device isn't detected by hotplug
 - it works without need for serialize_io or force_login_hack

I can post a verbose log of the session with 2.6.11.9 if you're
interested. I won't post the faulty ones... most were done with the
patched (botched) sbp2.

Performance, however, is really weird. The drive is a laptop HD 4500
rpm, rather sluggish. But transfer is slower with FW than with USB2!

rsync stats of an 890MB directory across two hfsplus partitions within
the drive over firewire (and "time" timings):

Number of files: 536
Number of files transferred: 476
Total file size: 890767851 bytes
Total transferred file size: 890767851 bytes
Literal data: 890767851 bytes
Matched data: 0 bytes
File list size: 10373
Total bytes sent: 890907640
Total bytes received: 9540

sent 890907640 bytes  received 9540 bytes  5959312.24 bytes/sec
total size is 890767851  speedup is 1.00

real    2m28.503s
user    0m18.066s
sys     0m7.649s

And the same copy operation over USB:

Number of files: 536
Number of files transferred: 476
Total file size: 890767851 bytes
Total transferred file size: 890767851 bytes
Literal data: 890767851 bytes
Matched data: 0 bytes
File list size: 10373
Total bytes sent: 890907640
Total bytes received: 9540

sent 890907640 bytes  received 9540 bytes  7990288.61 bytes/sec
total size is 890767851  speedup is 1.00

real    1m51.668s
user    0m16.941s
sys     0m8.969s

For reference, the USB time is roughly the same transfer time I get
with MacOSX using FW. It doesn't bother me at all, it actually reads &
writes from the same bus, so I am forcing the situation a bit. Writing
to the device is about twice as fast.

Even with usb available, the fw interface is much easier to deal with,
as this unit can drawpower from the fw cable, whereas usb doesn't give
it enough juice.

Looking at the changelog for the firmware, it sounds like it shipped
half-done. Shame on these guys!

cheers,


martin



