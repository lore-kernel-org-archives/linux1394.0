From: Manish Singh <manish.singh@oracle.com>
Subject: Re: Non-unique GUIDs on some hardware
Message-ID: <20040323041628.GA16333@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <20040323023343.GA15066@ca-server1.us.oracle.com> <1080014071.2898.12.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1080014071.2898.12.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 22 20:17:15 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Mar 22, 2004 at 07:54:31PM -0800, Steve Kinneberg wrote:
> On Mon, 2004-03-22 at 18:33, Manish Singh wrote:
> > So lately I've gotten a couple reports of people having trouble doing
> > shared disk with firewire, due to sbp2 devices rejecting logins from
> > multiple nodes. This is because some firewire hardware advertises the
> > same GUID for more than one physical device. The SBP2 spec explicitly
> > disallows more than one login from a single GUID.
> 
> SBP-2 isn't the only protocol that has a problem with multiple nodes
> with the same GUID.  IPv4 over 1394 will also have problems.

Hooray for lame vendors.
 
> > 
> > Is there any way this can be worked around? I tried the obvious of
> > overriding the GUID put into the bus info block in ohci_init_config_rom,
> > but the GUID advertised externally was still the same. Writing to
> > the OHCI registers didn't work either (and my reading of the standard
> > seems to disallow it anyway).
> 
> There are 2 registers in the OHCI that contain the GUID.  They can be
> written to only once if there is no EEPROM present to supply the GUID. 
> I do not believe that ohci_init_config_rom() writes to the appropriate
> registers.

Yeah, what I was saying was inserting reg_write calls to try to override
them didn't work. I didn't read the spec until after trying it. ;)
 
> > 
> > I'm a bit confused since I thought the bus info block was where the GUID
> > was read from for other nodes. Does firmware not allow that to change?
> 
> It is, but the OHCI directly handles read requests to the ConfigROM area
> directly.  It takes the GUID value directly out of it's internal
> registers when that part of the bus info block is read.

So there isn't any way to override the GUID? That sucks, I guess I have
to start maintaining a blacklist of vendors for firewire clustering.

-Manish



