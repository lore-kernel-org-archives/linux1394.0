Message-ID: <4D500819.1020309@ladisch.de>
Date: Mon, 07 Feb 2011 15:56:25 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/2] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
References: <4D46933D.5050609@ladisch.de>	<4D4FB7C8.7090501@ladisch.de>	<4D4FB7F6.8000801@ladisch.de>
	<20110207154025.13fdeba3@stein>
In-Reply-To: <20110207154025.13fdeba3@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> I am going to test this driver with LaCie FireWire Speakers and Griffin
> FireWave RSN.  BTW, FireWave is a 6-channel-out device which is targeted to
> be used on OS X as either a stereo or a 5.1-Dolby-surround output.  I heard
> that the 5.1 mode is configured by a vendor-specific AV/C command.  (The
> FireWave was sold with an OS X driver; without this vendor driver it just
> works as a stereo-out soundcard with OS X' stock driver.)

Jay has already tested the FireWave in 6-channel mode; in fact, this was
the only format that the previous patch supported for the FireWave.

If OS X works with two channels without knowing that the device expects
six, this implies that the device automatically detects the format of
the incoming stream, and that sending Dolby data (which would just be
two-channel data labeled as "SPDIF") should work too.


Regards,
Clemens



