From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
Message-ID: <20030529003930.GZ4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org> <20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek> <20030528224459.GV4123@phunnypharm.org> <1054166192.1229.126.camel@stevek> <20030528233449.GW4123@phunnypharm.org> <1054170802.1230.223.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1054170802.1230.223.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 18:33:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> problem:
> 
> 	scsi_id->max_payload_size = min(hpsb_speedto_maxrec[scsi_id->speed_code],
> 					(u8)(((be32_to_cpu(hi->host->csr.rom[2]) >> 12) & 0xf) - 1));
> 

FYI, sbp2 max_size is defined as "2 ^ (max_payload + 2)". So for 0x7
(S100, 512 bytes, which is 0x8 maxrec) is, "2 ^ 9" or 512.

The array should be called sbp2_speedto_max_payload[].

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



