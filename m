From: "Ben Backx" <ben@bbackx.com>
References: <200803041422.59490.jwilson@redhat.com>	<47CDAD6C.1060206@s5r6.in-berlin.de>	<001c01c8b762$d5475900$7fd60b00$@com>
	<482DBEAF.4000106@s5r6.in-berlin.de>
In-Reply-To: <482DBEAF.4000106@s5r6.in-berlin.de>
Subject: RE: Read Configuration Rom
Date: Fri, 16 May 2008 23:34:48 +0200
Message-ID: <002901c8b79c$aac3f7d0$004be770$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> -----Original Message-----
> From: linux1394-devel-bounces@lists.sourceforge.net [mailto:linux1394-
> devel-bounces@lists.sourceforge.net] On Behalf Of Stefan Richter
> Sent: 16 May 2008 19:05
> To: Ben Backx
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: Read Configuration Rom
> 
> Ben Backx wrote:
> > how can I read the configuration rom from my firewire device?
> 
> Since you write a kernel driver which uses the ieee1394 highlevel API,
> there you have two choices:
>    - perform read transactions,
>    - read the ROM cache which the ieee1394 core already read and
>      pre-parsed.
> 
> The latter is the better choice from the architectural POV.  The ROM
> cache is available through two entry points:  struct node_entry.csr
> contains the whole cache.  struct unit_directory.ud_kv points into the
> cache where the unit directory is located.  The data types of these
> members are defined in csr1212.h.
> 
> You find an example for reading the unit directory in
> sbp2.c::sbp2_parse_unit_directory().  If you need to read outside the
> unit directory, then you should probably have a look at how nodemgr.c
> reads the ROM.
> 

I still don't really get how I can read data from the rom. I know the
address of the data I want to read.
So eg, I want to read the 20 bytes starting from 0x224. But I don't really
see how this can be done :-(

Regards,
Ben




