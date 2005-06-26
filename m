Message-ID: <42BF0FE4.2040003@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [PATCH] csr1212.c: array indexes may be out of bound
References: <200506261009.j5QA92MV017328@einhorn.in-berlin.de> <20050626150944.GB16451@phunnypharm.org>
In-Reply-To: <20050626150944.GB16451@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 26 13:29:10 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> Should we blindly ignore improper indexes into arrays? Where are these
> indexes coming from, user space, internal in the driver, or csr rom's?
> 
> On Sun, Jun 26, 2005 at 12:09:02PM +0200, Stefan Richter wrote:
> 
>> The public functions csr1212_init_local_csr(), csr1212_parse_csr(),
>> csr1212_new_icon_descriptor_leaf() do not perform range checks on
>> indexes into static arrays. The patch prevents overflows in a simple
>> way but does not enforce proper input.

AFAIU the csr1212 library is meant to be potentially used by any driver 
that serves a bus with IEEE 1212 architecture and to be re-used as a 
userspace library. Of course, only the 1394 drivers use csr1212 right 
now. Access from userspace is possible through raw1394 but currently 
very limited. (Exposed by libraw1394 are: Read the whole local ROM, 
replace the whole local ROM. Available in raw1394 but not in libraw1394: 
Insert or remove ROM entries; this will be exposed by libraw1394 
eventually.)

Current callers are:

csr1212_init_local_csr() is used by ieee1394's add_host() and 
remove_host(). They always generate correct indexes.

csr1212_parse_csr() is used by nodemgr. The index comes from the 
nodemgr_get_max_rom() callback, and there it comes from the bus info 
block of a device. The value could therefore be bogus but it cannot be 
out of bound. csr1212 contains code to fall back to quadlet reads if 
block reads as indicated by the bus info block failed.

csr1212_new_icon_descriptor_leaf() is not called from anywhere at the 
moment.

That is, my statement "array indexes may be out of bound" is _only_ of 
theoretical nature at the moment. I should have mentioned that already 
in my previous post; sorry for the omission.
-- 
Stefan Richter
-=====-=-=-= -==- ==-=-
http://arcgraph.de/sr/



