Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030529003930.GZ4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org>
	 <20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek>
	 <20030528224459.GV4123@phunnypharm.org> <1054166192.1229.126.camel@stevek>
	 <20030528233449.GW4123@phunnypharm.org> <1054170802.1230.223.camel@stevek>
	 <20030529003930.GZ4123@phunnypharm.org>
Message-Id: <1054176785.3572.105.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 20:00:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, linux1394 <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-05-28 at 17:39, Ben Collins wrote:
> > problem:
> > 
> > 	scsi_id->max_payload_size = min(hpsb_speedto_maxrec[scsi_id->speed_code],
> > 					(u8)(((be32_to_cpu(hi->host->csr.rom[2]) >> 12) & 0xf) - 1));
> > 
> 
> FYI, sbp2 max_size is defined as "2 ^ (max_payload + 2)". So for 0x7
> (S100, 512 bytes, which is 0x8 maxrec) is, "2 ^ 9" or 512.
> 
> The array should be called sbp2_speedto_max_payload[].

Ok, I see the light now.  (Gotta practice that thinking thing after long
weekends.)  If IEEE adds a higher speed code but caps the max packet
size to 16K then sbp2_speedto_max_payload would be similarly capped.  If
IEEE adds a higher speed code and increases the max packet size, but
SBP2 decides to cap its max_payload then the 2 tables will get out of
sync.

I just realized another potential problem however.  I'm guessing that
the above code is trying to ensure that the the packet size does not
exceed the maximum packet size that either the host or the remote node
can handle.  If that is the case, then max_payload_size should be the
lesser of host's max_rec-1 or the remote node's max_rec-1.  This is
because it is possible (and permitted by 1394a) for a node to have
max_rec value that indicates a packet size less than the max allowed by
the speed (of course it cannot specify less than 512 byte packets for
its max).  That is why the max_rec field was added to the bus info block
in 1394a (the original 1394 spec didn't have a max_rec field and the max
packet size was locked to the data speed).  In fact, I have been using
an OHCI card that supports S400 speeds but can only handle 1024 byte
packets (it's been quite handy in testing link fragmentation).

Sorry for the trouble I caused.
Steve




