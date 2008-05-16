Message-ID: <482DBEAF.4000106@s5r6.in-berlin.de>
Date: Fri, 16 May 2008 19:04:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Read Configuration Rom
References: <200803041422.59490.jwilson@redhat.com>	<47CDAD6C.1060206@s5r6.in-berlin.de>
	<001c01c8b762$d5475900$7fd60b00$@com>
In-Reply-To: <001c01c8b762$d5475900$7fd60b00$@com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> how can I read the configuration rom from my firewire device?

Since you write a kernel driver which uses the ieee1394 highlevel API, 
there you have two choices:
   - perform read transactions,
   - read the ROM cache which the ieee1394 core already read and
     pre-parsed.

The latter is the better choice from the architectural POV.  The ROM 
cache is available through two entry points:  struct node_entry.csr 
contains the whole cache.  struct unit_directory.ud_kv points into the 
cache where the unit directory is located.  The data types of these 
members are defined in csr1212.h.

You find an example for reading the unit directory in 
sbp2.c::sbp2_parse_unit_directory().  If you need to read outside the 
unit directory, then you should probably have a look at how nodemgr.c 
reads the ROM.

A loosely related sidenote:  The new firewire stack also offers a ROM 
cache two highlevel drivers (and even to userspace drivers); this cache 
is not pre-parsed but there are very effective convenience macros and 
functions to parse it in highlevel drivers.  See 
fw-sbp2.c::sbp2_scan_unit_dir() for an example if you are curious.
-- 
Stefan Richter
-=====-==--- -=-= =----
http://arcgraph.de/sr/



