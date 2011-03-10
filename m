Date: Thu, 10 Mar 2011 15:25:17 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH 1/2 v7] ALSA: add LaCie FireWire Speakers/Griffin
	FireWave Surround driver
Message-ID: <20110310202517.GA24949@redhat.com>
References: <20110224180418.GE31519@redhat.com> <4D669F88.5040005@ladisch.de>
	<4D67588D.3000200@ladisch.de> <4D6CC2BE.2010506@ladisch.de>
	<20110301192233.GA2844@redhat.com> <4D6DF312.6000107@ladisch.de>
	<20110303224612.GA21068@redhat.com> <4D709848.4080101@ladisch.de>
	<20110308182324.GA26141@redhat.com> <4D779567.6090608@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D779567.6090608@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Once it went all static-y nothing could output coherent sound to my
FireWave, not even my gstreamer plugin.  My guess is that the firmware
on the device decided that it was time to take a breather.
Power-cycling the FireWave made it start working again.

I'm going to chalk this up as a hardware glitch.

     -- JF



