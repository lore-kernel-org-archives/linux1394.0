Subject: Re: 200GB WD drive only 137GB usable
References: <20030313220255.GA1396@cicero.werkleitz.de>
	<20030313222336.GB563@phunnypharm.org>
From: "James H. Cloos Jr." <cloos@jhcloos.com>
In-Reply-To: <20030313222336.GB563@phunnypharm.org>
Message-ID: <m3fzpomk44.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 15 12:49:19 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

>>>>> "Ben" == Ben Collins <bcollins@debian.org> writes:

>> If it's the oxford bridge, then my question is if there are any
>> firewire <-> ide bridges, that support larger disks than 137GB?

Ben> It's the bridge. You need to find one that supports LBA48. I
Ben> don't know of any personally.

Whatever bridge maxtor uses in their external drives would be a good
choice.  Their 160 GB sbp2 drives work well.

I don't know what bridge they use, though.  The warranty is void if
the (1394) case is opened, so I haven't inspected the internals....

Does anyone have a contact at Maxtor?

-JimC




