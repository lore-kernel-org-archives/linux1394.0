From: Ben Collins <bcollins@debian.org>
Subject: Re: An idea for the nodemgr
Message-ID: <20030523140408.GC400@phunnypharm.org>
References: <1053651131.589.4164.camel@stevek> <20030523061814.79066.qmail@web8102.in.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20030523061814.79066.qmail@web8102.in.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 23 07:52:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Balbir Singh <balbir_mls@yahoo.co.in>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, May 23, 2003 at 07:18:14AM +0100, Balbir Singh wrote:
> Hello, Steve,
> 
> > I'm looking at converting eth1394 to use the EUI (aka GUID) for the
> > hardware address and have some driver specific data that needs to be
> > associated with the GUID and would persist across bus resets for nodes
> > that were not removed.
> > 
> 
> I am a newbie with 1394, but why would you want to associate driver specific
> data with a GUID. Its time ieee1394 supported a mac address scheme, the problem
> is that addresses on XIP and Linux seem to clash (I saw this just two days
> ago).  Anyway, being able to update the configROM dynamically (which you plan
> to implement) is a good thing. In addition, do you have any thoughts on mapping
> the GUID (8 bytes) to Mac address  (6 bytes).

The Mac Address with Linux's 1394-IPv4 will be an 8byte mac address that
is the same as the GUID.

For one this never changes even across resets, disconnects, tornados and
tidal waves.

Secondly, IPv6-1394 will require this.

As far as the driver specific data, I'm not sure why you are against it
or what it has to do with the mac address. It is for internal
implementation of the driver. I have a feeling Steve is going to
associate the fragmentation tables and such with a ud's driver data.

> I have something in mind (just a thought)
> Both the 1394 GUID and Mac address contain vendor specific id's. We can
> maintain a mapping of 1394 vendor to Mac address vendor mapping. Hopefully
> there won't be more 1394 vendors than ethernet vendors. In addition for
> vendors producing both the 1394 and ethernet chipsets, lets use their
> ethernet vendor id in the mapping. Does this sound ok.

Why support mappings when we have a perfectly useful 8byte unique ID?


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



