Subject: Re: csr1212 status
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1056043863.9714.7133.camel@stevek>
References: <20030618041934.GM542@hopper.phunnypharm.org>
	<1055961041.6044.7069.camel@stevek>
	<20030619025352.GZ542@hopper.phunnypharm.org>
	<1055997099.1363.110.camel@dell>
	<20030619122925.GA542@hopper.phunnypharm.org>
	<1056041774.6045.7118.camel@stevek> 
	<20030619155611.GE542@hopper.phunnypharm.org> 
	<1056043863.9714.7133.camel@stevek>
Message-Id: <1056070958.9714.7169.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 18:03:17 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

Ok, I've taken in most of the suggestions and change a couple
interfaces.  I think I spotted the cause of the infinite loop Francois
reported and hopefully that's fixed now.  There is one problem that I
just thought of: someone attaches directory A to  directory B, then
attaches directory B to directory A.  That'll definitely cause an
infinite loop.  The Config ROM structure should form a directed acyclic
graph.

Changes in greater detail:
- Yanked out bit field descriptor leaves and replaced them with a boat
load of macros.  (Similar macros can be created for other leaf types.)

- Added 3 call back function pointers to the bus info block structure. 
More detail about their usage below.

- Changed csr1212_create_csr() interface.  May change again to based on
one of Francois's suggestions.

- Changed csr1212_generate_csr_image() interface to allow creation of
Config ROM data in Units Space in case Config ROM space fills up (not
yet complete).


The callback function pointers I've added may cause trouble with the
user space side of things (I have some other concerns about user space
usage of this code, but that'll be in another email after I can
formulate my thoughts better).  Anyway...

The bus_read() callback is used during parsing when the parser needs
help from the bus code to read data outside the ConfigROM space.  The
parser assumes that the bus code has read in the full 1K Config ROM
space and pointed to by the csr_image parameter, but it does not assume
that the bus code has read any Config ROM data outside that 1K region. 
The bus_read() callback uses the EUI because the node id isn't passed to
any part of csr1212 (maybe should consider changing that for parsing).

The other 2 callbacks, allocate_addr_range() and release_addr() are used
by the csr image generator.  They are used when the generated ConfigROM
is too large to fit in the 1K ConfigROM space and space is needed from
the Units Space.  Simply growing past the 1K area would be bad because,
it could possibly grow into IEC 61883-1's FCP register area (which isn't
too far away).  The callback allow the bus code to provide the policy by
which the address space is allocated.  The only caveat is that the
allocated space must reside in Units Space.


Enjoy,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




