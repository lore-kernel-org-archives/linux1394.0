From: Ben Collins <bcollins@debian.org>
Subject: Re: Big endian + hardware design
Message-ID: <20040219124827.GF456@phunnypharm.org>
References: <s034914b.005@EMAIL>
Mime-Version: 1.0
In-Reply-To: <s034914b.005@EMAIL>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 05:10:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chinmay Prasad Mishra <mishracp@myw.ltindia.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Feb 19, 2004 at 10:34:40AM +0530, Chinmay Prasad Mishra wrote:
> The last msg I sent was not delivered because the size was big therefore i am resending it without the file attachment..
> Hi all,
>        I am a hardware engineer and i am trying to interface an IBM PowerPC PPC405EP to an Intel Strata flash. I have some endian problems. I saw the mails in the group but still have some doubt. For my processor D0 is the MSB and D15 is the LSB. For my flash D0 is the LSB and D15 is the MSB. Therefore i am connecting D0 of PPC to D15 of flash and D15 of PPC to D0 of flash. I think this is correct but my customer is not quite sure about it. He has sent another design in which the processor and the flash interface was done with byte lane reversal. There is one more thing, like for programming the flash device an 8-bit command needs to be given and it should be on D[7:0] of the flash device. My customer is expecting a problem with this but i dont find any issues. Can you people throw some light on this topic. 

This has nothing to do with firewire, does it?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



