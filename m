From: Ben Collins <bcollins@debian.org>
Subject: Re: in_bus_reset watchdog
Message-ID: <20030302233156.GF458@phunnypharm.org>
References: <OF73A5F785.6CE5174C-ONC1256CDD.007FA49D@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF73A5F785.6CE5174C-ONC1256CDD.007FA49D@guardianit.se>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  2 15:38:55 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Mar 03, 2003 at 12:24:13AM +0100, Mathias Sundman wrote:
> 
> > > As I still suffer from getting stuck in a in_bus_reset state, I?d
> > > like to write a small "watchdog" app that monitors ieee1394 and
> > > reboots if I get stuck in in_bus_reset.
> > >
> > > How can I check this from userspace? Is the only way to do this
> > > to parse /proc/bus/ieee1394/devices?
> >
> > Why deal with a band-aide? Why not put some effort into why it is
> > getting stuck? If you go the band-aide route, why not just build
> > ohci1394 as a module and unload/load it when it occurs?
> 
> I will put some real effort into solving it the real way, but I just
> don?t have the time right now. In next week, I?ll be using this for
> a video conferance and I won?t be able to remotly administrate the
> box, so I just don?t want it to hang! After that, when things calm
> down again, I?ll go back to solving the real problem.
> 
> Yes, I was thinking of unloading/loading ohci1394 as a first attempt
> before rebooting, but my question was how to determine if I am in
> in_bus_reset state?

The procfile is the best way that I know of.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



