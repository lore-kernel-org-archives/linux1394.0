Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030529022057.GA4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org>
	 <20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek>
	 <20030528224459.GV4123@phunnypharm.org> <1054166192.1229.126.camel@stevek>
	 <20030528233449.GW4123@phunnypharm.org> <1054170802.1230.223.camel@stevek>
	 <20030529003930.GZ4123@phunnypharm.org>
	 <1054176785.3572.105.camel@localhost.localdomain>
	 <20030529022057.GA4123@phunnypharm.org>
Message-Id: <1054178417.3572.117.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 20:28:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, linux1394 <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-05-28 at 19:20, Ben Collins wrote:
> > in 1394a (the original 1394 spec didn't have a max_rec field and the max
> > packet size was locked to the data speed).  In fact, I have been using
> > an OHCI card that supports S400 speeds but can only handle 1024 byte
> > packets (it's been quite handy in testing link fragmentation).
> 
> Same here. My old TI card handles S400, but only a max_rec of 1024, and
> SBP-2 handles that fine.

The host side is covered by grabbing the max_rec field in the csr
(that's what the min() operation is taking care of).  The problem can
pop up if someone makes a SPB2 hardrive that communicates at S400 but
only handles 1024 byte packets.  Too bad the SBP2 emulation driver
mentioned in another thread doesn't exist yet, it'd be handy in testing
this condition.





