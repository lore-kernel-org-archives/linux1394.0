From: Ben Collins <bcollins@debian.org>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
Message-ID: <20040302030030.GO1078@phunnypharm.org>
References: <200403012239.i21Mdt0f030168@einhorn.in-berlin.de> <1078192976.4681.3.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1078192976.4681.3.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 19:19:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

> +        /* Serial EEPROM Sanity check. */
> +        if ((ohci->max_packet_size < 512) ||
> +           (ohci->max_packet_size > 4096)) {

I wouldn't do the 4096 thing. It wont be too much longer before we see
S1600, and I don't want things to crap out like this. Someone who can
support 8192 should not get dropped to 512 :)

If anything, just check for < 512 here. The core stack wont do anything
greater than what the sspd will allow anyway.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



