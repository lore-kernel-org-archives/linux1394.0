Date: Thu, 26 Nov 2015 21:47:42 +0100
From: Philippe De Muyter <phdm@macqel.be>
Subject: Re: gscanbus
Message-ID: <20151126204741.GA10755@frolo.macqel>
References: <20151126161821.GA5483@frolo.macqel> <20151126185500.774489af@kant>
MIME-Version: 1.0
In-Reply-To: <20151126185500.774489af@kant>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stephan,

On Thu, Nov 26, 2015 at 06:55:00PM +0100, Stefan Richter wrote:
> On Nov 26 Philippe De Muyter wrote:
> > I currently use gscanbus (0.7.1 with 2 patches) with the old linux firewire
> > stack.  I must now have gscanbus working with the new firewire stack.
> > 
> > Is a newer version of gscanbus available which works with the new firewire
> > stack ?
> 
> I am not aware of a gscanbus newer than 0.8.  This version is working with
> the current firewire drivers, and 0.7.x works too IIRC.
> 
> > I have tried gscanbus-0.8.0, but it fails with :
> > 
> > lcr@new:~> gscanbus   
> > Error while reading from IEEE1394: : Resource temporarily unavailable
> > something is wrong here
> > Error while reading from IEEE1394: : Resource temporarily unavailable
> > Could not read topologyMap
> > Error while reading from IEEE1394: : Resource temporarily unavailable
> > Could not read topologyMap
> > Error while reading from IEEE1394: : Resource temporarily unavailable
> > Error while reading from IEEE1394: : Resource temporarily unavailable
> [...]
> 
> This happens if gscanbus (via libraw1394) does not have access to
> all of the /dev/fw* files which belong to the bus that you wish to access.
> You either need to grant the user who runs gscanbus read/write permission
> to the relevant /dev/fw* (typically: all /dev/fw*), i.e. set the
> permissions manually or write an udev rule and store it in a file in
> /etc/udev/rules.d/ --- or you need to run gscanbus as root.

Thank you

The current permissions (default on OpenSuse 13.2) are :

new:~ # ls -l /dev/fw*
crw------- 1 root root  250, 0 Nov 16 15:30 /dev/fw0
crw-rw---- 1 root video 250, 1 Nov 16 15:30 /dev/fw1
new:~ #

Do you have a recommanded group name in which I could set /dev/fw0 and my user ?

My user is already in the video group to get access to the camera.

Philippe



