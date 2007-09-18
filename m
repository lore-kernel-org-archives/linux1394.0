From: Andi Kleen <ak@suse.de>
Subject: Re: fs_initcall_sync in PCI drivers? (was Re: Fixed problems running
	the OHCI 1394 code on Toshiba notebook)
Date: Tue, 18 Sep 2007 21:04:21 +0200
References: <46EFED66.8000802@freenet.de> <1190127660.6712.106.camel@cunning>
	<46F01BB8.5030500@s5r6.in-berlin.de>
In-Reply-To: <46F01BB8.5030500@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200709182104.21657.ak@suse.de>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, bk@suse.de
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, Frank <fgn123@freenet.de>, Ben Collins <ben.collins@ubuntu.com>


>
> I vote for reverting that change entirely, unless somebody can assure
> that fs_initcall_sync is really safe for PCI drivers.

Ok. The real solution for debugging is probably some variant of Bernd
Kaindl's early firewire patch (cc'ed). But there hasn't been any progress on
this recently :/

-Andi



