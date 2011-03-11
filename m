Message-ID: <4D79CE21.3030505@ladisch.de>
Date: Fri, 11 Mar 2011 08:24:17 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/2 v7] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
References: <20110224180418.GE31519@redhat.com>
	<4D779567.6090608@ladisch.de>	<20110310202517.GA24949@redhat.com>
	<201103102231.33800.arnold@arnoldarts.de>
In-Reply-To: <201103102231.33800.arnold@arnoldarts.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnold Krille <arnold@arnoldarts.de>
Cc: linux1394-devel@lists.sourceforge.net

Arnold Krille wrote:
> On Thursday 10 March 2011 21:25:17 Jay Fenlason wrote:
> > Once it went all static-y nothing could output coherent sound to my
> > FireWave, not even my gstreamer plugin.  My guess is that the firmware
> > on the device decided that it was time to take a breather.
> > Power-cycling the FireWave made it start working again.
> > 
> > I'm going to chalk this up as a hardware glitch.
> 
> Is there any number-size correlating with the usage time? Like running fine for
> UINT32_MAX seconds but then fail on wrap-around?

I doubt that Jay managed to let it run for 136 years.  :-)

2^32 samples at 48 kHz: 24 h 51 min
2^32 frames (8 kHz): 6 d 5 h 8 min
2^31 frames (8 kHz): 3 d 2 h 34 min


Regards,
Clemens



