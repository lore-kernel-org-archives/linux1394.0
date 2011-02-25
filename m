Date: Fri, 25 Feb 2011 14:23:06 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH v6] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
Message-ID: <20110225192306.GJ31519@redhat.com>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
	<20110224180418.GE31519@redhat.com> <4D669F88.5040005@ladisch.de>
	<4D67588D.3000200@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D67588D.3000200@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Oh, and nosy shows it re-setting the mute register to its current
value after every volume change, a needless waste of bus bandwidth.

		-- JF



