Date: Sun, 9 Mar 2008 23:02:25 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: optic fiber repeaters support status
Message-ID: <20080309220225.GA3411@netgate.macqel>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi ieee1394 linux experts,

I tried once again to use an optic fiber ieee1394b repeater to connect an
ieee1394a iidc camera to linux using now opensuse 10.3 (2.6.22.17-0.1-bigsmp).

That does not work :( i.e. linux does not even detect there is a camera
connected, and once I got in that situation, even with a direct ieee1394a
cable the camera is not detected anymore. coriander e.g. is blocked
endlessly in startup.

Of course, after a reboot, my iidc camera works flawlessly with a direct
ieee1394a cable.

Do you know if that repeater support problem is fixed in the current
sources or with the alternative stack or if some specific optic fiber
repeater happen to work ?

Thanks in advance.

PS : tomorrow I'll be able to provide the kernel messages if someone
is interested.

Philippe



