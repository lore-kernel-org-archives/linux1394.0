Subject: Re: An idea for the nodemgr
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030523140408.GC400@phunnypharm.org>
References: <1053651131.589.4164.camel@stevek>
	<20030523061814.79066.qmail@web8102.in.yahoo.com> 
	<20030523140408.GC400@phunnypharm.org>
Message-Id: <1053707664.1903.4201.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 23 09:35:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Balbir Singh <balbir_mls@yahoo.co.in>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-05-23 at 07:04, Ben Collins wrote:
> On Fri, May 23, 2003 at 07:18:14AM +0100, Balbir Singh wrote:
> > Hello, Steve,
> > 
> > > I'm looking at converting eth1394 to use the EUI (aka GUID) for the
> > > hardware address and have some driver specific data that needs to be
> > > associated with the GUID and would persist across bus resets for nodes
> > > that were not removed.
> > > 
> > 
> > I am a newbie with 1394, but why would you want to associate driver specific
> > data with a GUID. Its time ieee1394 supported a mac address scheme, the problem
> > is that addresses on XIP and Linux seem to clash (I saw this just two days
> > ago).  Anyway, being able to update the configROM dynamically (which you plan
> > to implement) is a good thing. In addition, do you have any thoughts on mapping
> > the GUID (8 bytes) to Mac address  (6 bytes).
> 
> The Mac Address with Linux's 1394-IPv4 will be an 8byte mac address that
> is the same as the GUID.
> 
> For one this never changes even across resets, disconnects, tornados and
> tidal waves.
> 
> Secondly, IPv6-1394 will require this.
> 
> As far as the driver specific data, I'm not sure why you are against it
> or what it has to do with the mac address. It is for internal
> implementation of the driver. I have a feeling Steve is going to
> associate the fragmentation tables and such with a ud's driver data.

Actually, I was originally thinking of using it to store the unicast
FIFO address, but that would be a good place for the fragmentation
tables as well.  Half the entries in struct eth1394_priv could be moved
to the unit directory driver data area which would eliminate a lot of
wasted space.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




