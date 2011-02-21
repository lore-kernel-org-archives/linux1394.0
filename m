Date: Mon, 21 Feb 2011 21:03:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
Message-ID: <20110221210301.2d7aac59@stein>
In-Reply-To: <20110221181432.GA31519@redhat.com>
References: <4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
	<20110215222552.GT17349@redhat.com> <4D5BA35D.4070702@ladisch.de>
	<20110217215034.GW17349@redhat.com> <4D5E26E1.1030303@ladisch.de>
	<20110221181432.GA31519@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 21 Jay Fenlason wrote:
> One other interesting thing about the patch.  In PulseAudio, it
> describes the FireWire device as "VT6306/7/8 [Fire II(M)] IEEE 1394
> OHCI Controller", which makes me think that it's getting the name from
> the local device, rather than the FireWave.

Looks as if PulseAudio takes this from PCI IDs that it finds in sysfs (by
iterating through parent devices until it finds familiar attribute names).
-- 
Stefan Richter
-=====-==-== --=- =-=-=
http://arcgraph.de/sr/



