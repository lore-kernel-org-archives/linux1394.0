From: Olaf Hering <olh@suse.de>
Subject: Re: 2.6.3-bk6 - ieee1394 working again
Message-ID: <20040225184213.GA25730@suse.de>
References: <1077660126.5514.2.camel@linuxbox.home.bluffs.ab.ca> <20040224220715.GN468@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040224220715.GN468@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 25 10:52:06 2004
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Dale K Dicks <dale_d@telusplanet.net>, IEEE 1394 <linux1394-devel@lists.sourceforge.net>

 On Tue, Feb 24, Ben Collins wrote:

> On Tue, Feb 24, 2004 at 03:02:06PM -0700, Dale K Dicks wrote:
> > i installed -bk6 today and my iPod is working again.  thanks!
> 
> Cool!
> 
> > only one error - and i think it is from "hotplug"
> > 
> > appears on tty0 when you connect the iPod and load the modules:
> > 
> > cat:
> > //sys/devices/pci0000:00/0000:00:ie.0/0000:02:0a.2/fw-host0/00a2700020a6aa0/00a2700020abaa0-0/host6/g:0:0:0/type : no such file or directory
> 
> Yeah, I am getting messages from /sbin/hotplug (ieee1394.agent) aswell.
> Not sure why.

The block layer is buggy, it runs the events for the 'main' device much
too early. happens also with ide-cd as example.

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



