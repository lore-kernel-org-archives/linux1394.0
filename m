Date: Mon, 21 Feb 2011 13:14:33 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
Message-ID: <20110221181432.GA31519@redhat.com>
References: <4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
	<20110215222552.GT17349@redhat.com> <4D5BA35D.4070702@ladisch.de>
	<20110217215034.GW17349@redhat.com> <4D5E26E1.1030303@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D5E26E1.1030303@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

One other interesting thing about the patch.  In PulseAudio, it
describes the FireWire device as "VT6306/7/8 [Fire II(M)] IEEE 1394
OHCI Controller", which makes me think that it's getting the name from
the local device, rather than the FireWave.

			-- JF



