Subject: Re: _Not_ getting rid of raw1394_update_config_rom?
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20050805204335.GX31896@conscoop.ottawa.on.ca>
References: <20050804202039.GP31896@conscoop.ottawa.on.ca>
	 <1123206175.2955.35.camel@mightymouse>
	 <20050805204335.GX31896@conscoop.ottawa.on.ca>
Message-Id: <1123293196.2955.28.camel@mightymouse>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 18:54:05 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2005-08-05 at 16:43 -0400, Jody McIntyre wrote:
> On Thu, Aug 04, 2005 at 06:42:55PM -0700, Steve Kinneberg wrote:
> 
> > 
> > How the old API fits into this is it just simply overwrites the
> > generated image.  If, for some reason, the master ConfigROM structure
> > were to change, then the ConfigROM image set by the old API would be
> > lost.  Also, the old problems with the old API still exist as they
> > cannot dealt with due its design.
> 
> I realize all this and I still want to use the old API.  If I'm aware of
> its limitations, what harm can I do?

If you get something wrong in the ConfigROM and a remote device doesn't
handle corrupted ConfigROMs properly, then it could confuse or crash the
remote device.  Parsing the ConfigROMs is not a trivial task.  I don't
really have a problem anyone using the old API for their private
purposes.  It's just that I'd prefer seeing a couple of hoops to jump
through to do so rather than a simple function call passing a string of
bytes.  Perhaps making the old API a conditional compiled section where
the default is for it to be excluded.  Hopefully the major distros will
leave it out, but people like you, who have the technical capability and
willingness to accept the risk, can build your own version of the
library.


> 
> > Besides, why would you want to spoof the Vendor ID and descriptor to
> > match some mLAN device?  The Vendor ID should _NEVER_ be used to
> > indicate the capability of a device.  That's what all the Instance,
> > Unit, and Feature directories in the ConfigROM are for.  The mLAN
> > capabilities should be described under a Unit/Feature directory which
> > can easily be added using the new API.
> 
> I don't want to pretend to be _an_ mLAN device.  I want to pretend to be
> _this_ mLAN device.  You're right, what I described may not be nessary
> (I won't be able to test again until I have access to an OSX box) but
> something like it is.  Just adding a directory doesn't seem to be
> enough.

Often times, there is more than one directory.  Did you get all the
directories?  I actually expect that you did, I'm just trying to cover
all the bases.  A while back I posted a tool to dump the entire contents
of ConfigROMs from remote devices.  It's an easy way to quickly verify
the ConfigROM directories.  If need be, I could try to dig up a copy and
post it again.

Another thought that occurred to me is that the some of the entries in
the mLAN device's ConfigROM may point to other FW addresses on that
device.  The remote device may not establish a connection if it can't
access these addresses when your Linux box is pretending to be that mLAN
device.  (I'm not familiar with mLAN, so this is just pure speculation.)
A quick way to find out is to use the csr_dump tool.  If any of the leaf
nodes are Unit_Location or Modifiable_Descriptor, then you'll probably
need to figure out what is going on there.


> 
> Another example of something someone may want to do that the new API
> does not allow (again, for testing or development) would be to _not_
> claim IPv4 capabilities.

Actually, the proper way to handle that is for the IPv4 ConfigROM stuff
to be moved back into eth1394.c where it belongs.  I know I agreed to
the change when it was done, but in hind sight, I think it was a
mistake.  That, however, is a topic for another thread.


> 
> So I'd like to keep the old API.  Again, what harm does it do?

My personal opinion is if there is a hoop to jump through before using
it, then it can stay.  The conditional compile hoop would definitely be
sufficient.

> 
> Jody

-- 
Steve Kinneberg




