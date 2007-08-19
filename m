Message-ID: <bfc363a00708190201q363377c7xbd6bac416ce37c0b@mail.gmail.com>
Date: Sun, 19 Aug 2007 05:01:30 -0400
From: "Joel Snyder" <joelio.snyder@gmail.com>
Subject: Possible Copyright Infringement.
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello!  Recently I was crawling the web for digital musical
instruments to buy for my GNU/Linux computers.  As a dedicated hacker
to free software, I was looking for unsupported, yet interesting
technologies of instruments to add drivers for Linux.  One very cool
thing I found was this Hacken Audio Continuum Fingerboard -->
http://www.hakenaudio.com/Continuum/html/overview/Intro.html  .
Interestingly enough, I realized how much processing power was needed
for that instrument, and wanted to learn about the internals.  The
manufacturer provides firmware, which can be downloaded at
http://www.hakenaudio.com/Continuum/Firmware/Continuum196pc.zip .
After unzipping, locating the .bin firmware file (which is actually
gzipped), and then sending through objdump, one can see what seems (to
me at least) to be strings quite clearly from the Linux IEEE1394 SBP2
driver... (that was one of the most prominent strings I noticed
quickly).  Of course, one can probably deduce it's running the Linux
kernel, and so other copyright issues may arise as well.  To verify if
this is correct, please run objdump on the firmware using the machine
settings for a PowerPC 405GP chipset (which I gathered from reading
the strings as well).  I would love to see the sources available to
the amazing device, and hope that the company making these very neat
devices is doing so in a legal way.  Thank you for reading -- best of
luck on hacking, Joel Snyder : )



