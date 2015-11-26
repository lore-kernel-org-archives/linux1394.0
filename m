Date: Thu, 26 Nov 2015 18:55:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: gscanbus
Message-ID: <20151126185500.774489af@kant>
In-Reply-To: <20151126161821.GA5483@frolo.macqel>
References: <20151126161821.GA5483@frolo.macqel>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@macqel.be>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 26 Philippe De Muyter wrote:
> I currently use gscanbus (0.7.1 with 2 patches) with the old linux firewire
> stack.  I must now have gscanbus working with the new firewire stack.
> 
> Is a newer version of gscanbus available which works with the new firewire
> stack ?

I am not aware of a gscanbus newer than 0.8.  This version is working with
the current firewire drivers, and 0.7.x works too IIRC.

> I have tried gscanbus-0.8.0, but it fails with :
> 
> lcr@new:~> gscanbus   
> Error while reading from IEEE1394: : Resource temporarily unavailable
> something is wrong here
> Error while reading from IEEE1394: : Resource temporarily unavailable
> Could not read topologyMap
> Error while reading from IEEE1394: : Resource temporarily unavailable
> Could not read topologyMap
> Error while reading from IEEE1394: : Resource temporarily unavailable
> Error while reading from IEEE1394: : Resource temporarily unavailable
[...]

This happens if gscanbus (via libraw1394) does not have access to
all of the /dev/fw* files which belong to the bus that you wish to access.
You either need to grant the user who runs gscanbus read/write permission
to the relevant /dev/fw* (typically: all /dev/fw*), i.e. set the
permissions manually or write an udev rule and store it in a file in
/etc/udev/rules.d/ --- or you need to run gscanbus as root.
-- 
Stefan Richter
-=====-===== =-== ==-=-
http://arcgraph.de/sr/



