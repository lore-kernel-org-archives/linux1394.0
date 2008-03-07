Message-ID: <47D186C9.5070209@s5r6.in-berlin.de>
Date: Fri, 07 Mar 2008 19:17:45 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/2] firewire: fw-sbp2: set sane transaction retry limits
	for	all sbp2 targets
References: <200803060015.40357.jwilson@redhat.com>
In-Reply-To: <200803060015.40357.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> At the moment, the firewire stack doesn't try to set either a retry_limit or 
> cycle_limit in the BUSY_TIMEOUT register for the single-phase or dual-phase 
> retry protocols, respectively. This is fine with many newer devices that have 
> started to implement SBP-3 compliance, because the SBP-3 spec breaks 
> compliance with the 1394-1995 spec, which SBP-2-only devices (should) be 
> adhering to, which says to set their single-phase protocol retry limit to 
> zero and dual-phase cycle_limit to either 0 (not supported) or 200.

BTW, here is what my devices show as start value in busy_timeout:

OXUF922, OXFW912, OXUF924DSB:		00 00 00 0F
OXFW911 (with 128 GB limit):		00 00 00 02
INIC2430, PL3507, SYMFW*, TSB42AA9(A):	00 00 00 00
Apple Mac mini in target mode:		0F 00 00 00
-- 
Stefan Richter
-=====-==--- --== --===
http://arcgraph.de/sr/



