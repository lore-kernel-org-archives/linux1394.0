From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
Message-ID: <20030529002730.GY4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org> <20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek> <20030528224459.GV4123@phunnypharm.org> <1054166192.1229.126.camel@stevek> <20030528233449.GW4123@phunnypharm.org> <1054170802.1230.223.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1054170802.1230.223.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 18:21:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, May 28, 2003 at 06:13:19PM -0700, Steve Kinneberg wrote:
> On Wed, 2003-05-28 at 16:34, Ben Collins wrote:
> > > If sbp2.c needs values for its max_rec that are just one off from what
> > > the 1394 spec defines, wouldn't it make more sense from a maintenance
> > > standpoint to use a single table and various drivers compute their own
> > > values from that table?
> > 
> > You're assuming that there's a one-to-one translation. There may not be.
> > So for now, I would use seperate table just for sbp2. I've not seen
> > anything in the rest of the code that needs anything like this.
> > 
> 
> If that assumption should not be taken, then lines 1697-1698 of the
> trunk version of sbp2.c in the function sbp2_max_speed_and_size() has a
> problem:
> 
> 	scsi_id->max_payload_size = min(hpsb_speedto_maxrec[scsi_id->speed_code],
> 					(u8)(((be32_to_cpu(hi->host->csr.rom[2]) >> 12) & 0xf) - 1));
> 
> scsi_id->max_payload_size may be set to a value based off the max_rec
> field in the bus info block for the host.
> 
> Tomorrow, I can submit an updated sbp2.c that includes its own private
> _speedto_maxrec table (or send a patch if you wish to review it first),
> but I'd suggest that someone who has greater familiarity with sbp2.c
> figure out what they want to do about those lines and check to make sure
> that the same assumption isn't happening elsewhere.

Notice the "- 1" when it uses csr.rom. SBP-2 knows that it's expected
value is one less than ieee1394's.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



